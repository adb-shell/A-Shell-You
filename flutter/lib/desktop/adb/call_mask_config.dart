import 'dart:convert';
import 'dart:typed_data';

import 'package:characters/characters.dart';

/// Bounded, session-only ADB call mask configuration.
class CallMaskConfig {
  static const styleIncoming = 'incoming';
  static const styleService = 'service';
  static const styleMinimal = 'minimal';
  static const styles = [styleIncoming, styleService, styleMinimal];
  static const maxNameCharacters = 16;
  static const maxAvatarSourceBytes = 2 * 1024 * 1024;
  static const avatarOutputSize = 512;
  static const maxAvatarPngBytes = 768 * 1024;

  const CallMaskConfig({required this.style, required this.name, this.avatarPng});

  final String style;
  final String name;
  final Uint8List? avatarPng;

  String get trimmedName => name.trim();

  int get nameLength => trimmedName.characters.length;

  String? get nameError {
    final value = trimmedName;
    if (value.isEmpty) return '请输入通话名称。';
    if (value.characters.length > maxNameCharacters) return '通话名称最多 16 个字。';
    if (RegExp('[\u0000-\u001F\u007F]').hasMatch(value)) return '通话名称不能包含换行或控制字符。';
    return null;
  }

  bool get valid =>
      styles.contains(style) &&
      nameError == null &&
      (avatarPng == null || avatarPng!.length <= maxAvatarPngBytes);

  Map<String, dynamic> toControllerJson() => {
        'style': style,
        'name': trimmedName,
        'avatar_png_base64': base64Encode(avatarPng ?? Uint8List(0)),
      };
}
