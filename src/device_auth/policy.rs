//! Provider selection never replaces a pinned device identity.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Provider {
    Platform,
    Software,
}

impl Provider {
    pub fn name(self) -> &'static str {
        match self {
            Self::Platform => "Microsoft Platform Crypto Provider",
            Self::Software => "Microsoft Software Key Storage Provider",
        }
    }

    pub fn from_name(name: &str) -> Option<Self> {
        [Self::Platform, Self::Software]
            .into_iter()
            .find(|provider| provider.name() == name)
    }
}

// Only an unpinned legacy probe may treat these errors as unavailable hardware.
// Access denied, damaged keys and other unexpected errors must propagate.
pub fn legacy_unavailable(status: u32) -> bool {
    matches!(
        status,
        0x80090013 | 0x8009001e | 0x80090029 | 0x80090030 | 0x8028400f
    )
}

pub fn select(pinned: Option<Provider>, legacy_present: bool) -> Provider {
    pinned.unwrap_or(if legacy_present {
        Provider::Platform
    } else {
        Provider::Software
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn fresh_devices_do_not_require_tpm() {
        assert_eq!(select(None, false), Provider::Software);
    }

    #[test]
    fn legacy_identity_is_retained() {
        assert_eq!(select(None, true), Provider::Platform);
    }

    #[test]
    fn provider_pin_survives_hardware_changes() {
        for present in [false, true] {
            assert_eq!(
                select(Some(Provider::Platform), present),
                Provider::Platform
            );
            assert_eq!(
                select(Some(Provider::Software), present),
                Provider::Software
            );
        }
    }

    #[test]
    fn unexpected_errors_cannot_enable_migration() {
        for status in [0x80090010, 0x8009000b, 0x80090020, 5, 0] {
            assert!(!legacy_unavailable(status));
        }
        assert!(legacy_unavailable(0x8028400f));
        assert!(legacy_unavailable(0x80090030));
        assert!(Provider::from_name("unknown").is_none());
        for provider in [Provider::Platform, Provider::Software] {
            assert_eq!(Provider::from_name(provider.name()), Some(provider));
        }
    }
}
