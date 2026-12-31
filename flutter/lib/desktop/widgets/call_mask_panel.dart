import 'dart:typed_data';

import 'package:characters/characters.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;

import '../adb/call_mask_config.dart';
import '../adb/remote_adb_mirror.dart';

/// Session-scoped owner for the ADB call mask panel and its in-memory draft.
class CallMaskPanelController extends ChangeNotifier {
  CallMaskPanelController(this.mirror) {
    mirror.addListener(_onMirror);
  }

  final RemoteAdbMirror mirror;
  final TextEditingController nameController =
      TextEditingController(text: '客户服务中心');
  bool visible = false;
  String style = CallMaskConfig.styleService;
  Uint8List? avatarPng;
  String avatarError = '';
  int revision = 0;
  int? _appliedRevision;
  bool _picking = false;
  bool _disposed = false;

  void _onMirror() {
    if (!_disposed) notifyListeners();
  }

  CallMaskConfig get config =>
      CallMaskConfig(style: style, name: nameController.text, avatarPng: avatarPng);

  String get nameError => config.nameError ?? '';

  bool get picking => _picking;

  bool get activeWithCurrentConfig =>
      mirror.callPhase == 'on' && _appliedRevision == revision;

  bool get canStart =>
      !_picking &&
      config.valid &&
      mirror.callAvailable &&
      mirror.canCallOn &&
      !activeWithCurrentConfig;

  String get primaryLabel {
    if (mirror.callPhase == 'starting') return '正在开启…';
    if (mirror.callPhase == 'on') {
      return activeWithCurrentConfig ? '通话遮罩已开启' : '重新应用';
    }
    if (mirror.callPhase == 'stopping') return '正在关闭…';
    if (mirror.callPhase == 'error') return '重试开启';
    return '开启通话遮罩';
  }

  String get statusLabel {
    if (!mirror.callSupported) return '等待 ADB 能力';
    if (mirror.callPhase == 'on') return '已开启 · ADB Shell';
    if (mirror.callPhase == 'starting') return '正在开启…';
    if (mirror.callPhase == 'stopping') return '正在关闭…';
    if (mirror.callPhase == 'error') return '开启失败';
    return mirror.callAvailable ? 'ADB Shell · 已就绪' : '等待 ADB 连接';
  }

  void setVisible(bool value) {
    if (_disposed || visible == value) return;
    visible = value;
    notifyListeners();
  }

  void closePanel() => setVisible(false);

  void _draftChanged() {
    if (_disposed) return;
    revision++;
    notifyListeners();
  }

  void setName(String value) {
    if (_disposed) return;
    _draftChanged();
  }

  void setStyle(String value) {
    if (_disposed || !CallMaskConfig.styles.contains(value) || style == value) return;
    style = value;
    _draftChanged();
  }

  void clearAvatar() {
    if (_disposed || avatarPng == null) return;
    avatarPng = null;
    avatarError = '';
    _draftChanged();
  }

  Future<void> pickAvatar() async {
    if (_disposed || _picking) return;
    _picking = true;
    avatarError = '';
    notifyListeners();
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp'],
        withData: true,
      );
      if (_disposed || result == null) return;
      final file = result.files.single;
      final bytes = file.bytes;
      if (bytes == null || bytes.isEmpty) throw '无法读取图片文件，请重试。';
      if (bytes.length > CallMaskConfig.maxAvatarSourceBytes) {
        throw '图片超过 2 MB，请压缩后再试。';
      }
      final decoded = img.decodeImage(bytes);
      if (decoded == null) throw '无法识别该图片，请换用 PNG、JPG 或 WebP。';
      if (decoded.width < 64 || decoded.height < 64) {
        throw '图片尺寸太小，请使用至少 64×64 的图片。';
      }
      Uint8List encoded = Uint8List.fromList(img.encodePng(
        img.copyResizeCropSquare(
          decoded,
          size: CallMaskConfig.avatarOutputSize,
          interpolation: img.Interpolation.linear,
        ),
        level: 6,
      ));
      if (encoded.length > CallMaskConfig.maxAvatarPngBytes) {
        encoded = Uint8List.fromList(img.encodePng(
          img.copyResizeCropSquare(
            decoded,
            size: 384,
            interpolation: img.Interpolation.linear,
          ),
          level: 6,
        ));
      }
      if (encoded.length > CallMaskConfig.maxAvatarPngBytes) {
        throw '头像处理失败，请更换图片。';
      }
      if (_disposed) return;
      avatarPng = encoded;
      _draftChanged();
    } catch (error) {
      if (_disposed) return;
      avatarError = error is String ? error : '图片读取失败，请重试。';
      notifyListeners();
    } finally {
      _picking = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> startOrReapply() async {
    if (_disposed || !canStart) return;
    final targetRevision = revision;
    await mirror.setCallMask(true, config: config);
    if (_disposed) return;
    _appliedRevision = targetRevision;
    notifyListeners();
  }

  Future<void> closeCall() async {
    if (_disposed) return;
    await mirror.setCallMask(false);
  }

  @override
  void dispose() {
    _disposed = true;
    mirror.removeListener(_onMirror);
    nameController.dispose();
    super.dispose();
  }
}

class CallMaskPanel extends StatelessWidget {
  const CallMaskPanel({super.key, required this.controller, required this.maxHeight});

  final CallMaskPanelController controller;
  final double maxHeight;

  static const _bg = Color(0xFF11161E);
  static const _card = Color(0xFF0D1219);
  static const _border = Color(0xFF2A3546);
  static const _text = Color(0xFFE8EEF7);
  static const _muted = Color(0xFF8B99AD);
  static const _blue = Color(0xFF4C8DFF);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final mirror = controller.mirror;
        final config = controller.config;
        return Material(
          color: Colors.transparent,
          child: Container(
            width: 520,
            constraints: BoxConstraints(maxHeight: maxHeight),
            decoration: BoxDecoration(
              color: _bg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _border),
              boxShadow: const [
                BoxShadow(color: Color(0x88000000), blurRadius: 32, offset: Offset(0, 16)),
              ],
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(mirror),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Divider(height: 1, color: Color(0xFF242E3C)),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 166, child: _buildPreview(config)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildControls(config, mirror)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildFoot(mirror, config),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(RemoteAdbMirror mirror) {
    final color = mirror.callPhase == 'on'
        ? const Color(0xFF7AE0B1)
        : mirror.callPhase == 'error'
            ? const Color(0xFFF0A28F)
            : mirror.callAvailable
                ? const Color(0xFF8EB8FF)
                : const Color(0xFF9AA6B8);
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF5E9AFF), Color(0xFF2C66E5)],
            ),
          ),
          child: const Icon(Icons.call_outlined, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('通话遮罩', style: TextStyle(color: _text, fontSize: 19, fontWeight: FontWeight.w700)),
              SizedBox(height: 2),
              Text('客户设备 · Android 会话', style: TextStyle(color: _muted, fontSize: 11.5)),
            ],
          ),
        ),
        Container(
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.10),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: color.withOpacity(0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Text(controller.statusLabel, style: TextStyle(color: color, fontSize: 10.5, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        IconButton(
          tooltip: '关闭面板',
          onPressed: controller.closePanel,
          icon: const Icon(Icons.close, size: 19, color: _muted),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }

  Widget _buildPreview(CallMaskConfig config) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text('Android 端预览', style: TextStyle(color: _muted, fontSize: 11.5, fontWeight: FontWeight.w600)),
            Spacer(),
            Text('纯黑 · 不可触', style: TextStyle(color: Color(0xFF647186), fontSize: 9.5)),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: 164,
          height: 390,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xFF030508),
            borderRadius: BorderRadius.circular(27),
            border: Border.all(color: const Color(0xFF344155)),
            boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 18, offset: Offset(0, 10))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: ColoredBox(
              color: Colors.black,
              child: _CallPreviewScreen(config: config),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: 164,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: _card,
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: const Color(0xFF1E2835)),
          ),
          child: const Column(
            children: [
              _PreviewNote(label: '手机', value: '纯黑底、头像、名称', good: true),
              SizedBox(height: 5),
              _PreviewNote(label: 'PC', value: '底层原画面，不叠加', good: true),
              SizedBox(height: 5),
              _PreviewNote(label: '触摸', value: '无按钮 · 不拦截'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControls(CallMaskConfig config, RemoteAdbMirror mirror) {
    final nameError = controller.nameError;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldHead('圆形头像', '自动居中裁切'),
        Row(
          children: [
            CallAvatar(bytes: controller.avatarPng, name: config.trimmedName, size: 54),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OutlinedButton(
                  onPressed: controller.picking ? null : controller.pickAvatar,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 28),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    visualDensity: VisualDensity.compact,
                    foregroundColor: const Color(0xFFD2DDEB),
                    side: const BorderSide(color: Color(0xFF344156)),
                    textStyle: const TextStyle(fontSize: 11),
                  ),
                  child: Text(controller.picking ? '处理中…' : '选择图片'),
                ),
                TextButton(
                  onPressed: controller.avatarPng == null ? null : controller.clearAvatar,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(0, 22),
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    foregroundColor: const Color(0xFF6E9EF0),
                    textStyle: const TextStyle(fontSize: 10.5),
                  ),
                  child: const Text('恢复默认头像'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          controller.avatarError.isNotEmpty
              ? controller.avatarError
              : 'PNG / JPG / WebP · ≤ 2 MB · 输出 512×512 PNG',
          style: TextStyle(
            color: controller.avatarError.isNotEmpty ? const Color(0xFFF0A28F) : const Color(0xFF667488),
            fontSize: 9.5,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 10),
        _fieldHead('通话名称', '${config.trimmedName.characters.length} / ${CallMaskConfig.maxNameCharacters} 字'),
        TextField(
          controller: controller.nameController,
          onChanged: controller.setName,
          maxLines: 1,
          style: const TextStyle(color: _text, fontSize: 13.5, fontWeight: FontWeight.w500),
          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'[\r\n\t]'))],
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: const Color(0xFF0B1017),
            hintText: '输入手机上显示的名称',
            hintStyle: const TextStyle(color: Color(0xFF5D6B80), fontSize: 12),
            errorText: nameError.isEmpty ? null : nameError,
            errorStyle: const TextStyle(fontSize: 9.5, color: Color(0xFFF0A28F)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Color(0xFF344156)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: _blue),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Color(0xFFB76555)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Color(0xFFE28C78)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _fieldHead('界面样式', '只改手机端显示'),
        Row(
          children: [
            for (final item in const [
              (CallMaskConfig.styleIncoming, '来电式'),
              (CallMaskConfig.styleService, '客服式'),
              (CallMaskConfig.styleMinimal, '极简式'),
            ])
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: item.$1 == CallMaskConfig.styleMinimal ? 0 : 6),
                  child: _StyleCard(
                    value: item.$1,
                    label: item.$2,
                    selected: controller.style == item.$1,
                    onTap: () => controller.setStyle(item.$1),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        _fieldHead('生效通道', '当前会话能力'),
        _ChannelRow(
          title: 'ADB Shell',
          tag: mirror.callAvailable ? '推荐' : '等待',
          subtitle: '图层排除采集 · PC 保留完整底层画面',
          selected: true,
          enabled: true,
          onTap: null,
        ),
        const SizedBox(height: 6),
        const _ChannelRow(
          title: '无障碍',
          tag: '未启用',
          subtitle: '仅手机视觉可做；PC 完整底层无法保留',
          selected: false,
          enabled: false,
          onTap: null,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF2D66D9).withOpacity(0.09),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF477EE8).withOpacity(0.18)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 1),
                child: Icon(Icons.info_outline, color: Color(0xFF73A6FF), size: 14),
              ),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'ADB Shell 模式：黑层与头像/文字层均不进入采集。手机显示通话画面，电脑照常看到并操作底层内容。',
                  style: TextStyle(color: Color(0xFF8EA0BA), fontSize: 10, height: 1.45),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFoot(RemoteAdbMirror mirror, CallMaskConfig config) {
    final canClose = mirror.canCallOff && !controller.picking;
    final error = mirror.callError;
    final helper = error.isNotEmpty
        ? error
        : mirror.callPhase == 'on'
            ? controller.activeWithCurrentConfig
                ? '已应用到手机；电脑画面仍为底层原画面。'
                : '配置已改动，点击“重新应用”更新手机上的头像/名称/样式。'
            : !mirror.callSupported
                ? '需要已激活的内置 ADB 服务与新版本 Android 端。'
                : '发送到当前会话 · 不新增系统权限 · 不修改系统亮度';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 42,
                child: ElevatedButton.icon(
                  onPressed: controller.canStart ? controller.startOrReapply : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _blue,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFF243247),
                    disabledForegroundColor: const Color(0xFF718096),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  icon: const Icon(Icons.call_outlined, size: 17),
                  label: Text(controller.primaryLabel),
                ),
              ),
            ),
            const SizedBox(width: 9),
            SizedBox(
              width: 92,
              height: 42,
              child: OutlinedButton(
                onPressed: canClose ? controller.closeCall : null,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFDCE7F7),
                  disabledForegroundColor: const Color(0xFF5B697E),
                  side: BorderSide(color: canClose ? const Color(0xFF3B4A60) : const Color(0xFF263142)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                ),
                child: const Text('关闭'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          helper,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: error.isNotEmpty ? const Color(0xFFF0A28F) : const Color(0xFF6C7A90),
            fontSize: 10,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  Widget _fieldHead(String title, String note) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Text(title, style: const TextStyle(color: Color(0xFFB6C2D4), fontSize: 11.5, fontWeight: FontWeight.w600)),
          const Spacer(),
          Text(note, style: const TextStyle(color: Color(0xFF647186), fontSize: 9.5)),
        ],
      ),
    );
  }
}

class _PreviewNote extends StatelessWidget {
  const _PreviewNote({required this.label, required this.value, this.good = false});

  final String label;
  final String value;
  final bool good;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 30,
          child: Text(
            label,
            style: TextStyle(
              color: good ? const Color(0xFF7AD8AC) : const Color(0xFF7E8CA0),
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(value, style: const TextStyle(color: Color(0xFF90A0B6), fontSize: 9, height: 1.25)),
        ),
      ],
    );
  }
}

class _StyleCard extends StatelessWidget {
  const _StyleCard({required this.value, required this.label, required this.selected, required this.onTap});

  final String value;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 74,
        padding: const EdgeInsets.fromLTRB(6, 7, 6, 5),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF1A2A47) : const Color(0xFF0D1219),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: selected ? const Color(0xFF4D8BFF) : const Color(0xFF2A3546)),
        ),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0x14FFFFFF)),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 19,
                            height: 19,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFFA7C6FF), Color(0xFF4A76DA)],
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(width: value == 'service' ? 18 : 26, height: 2.5, color: const Color(0x99FFFFFF)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(label, style: TextStyle(color: selected ? const Color(0xFFE1EBFF) : const Color(0xFFB4C1D2), fontSize: 10)),
              ],
            ),
            if (selected)
              const Positioned(
                right: 3,
                top: 3,
                child: Icon(Icons.check_circle, color: Color(0xFF5B97FF), size: 13),
              ),
          ],
        ),
      ),
    );
  }
}

class _ChannelRow extends StatelessWidget {
  const _ChannelRow({
    required this.title,
    required this.tag,
    required this.subtitle,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String title;
  final String tag;
  final String subtitle;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF17233B) : const Color(0xFF0D1219),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: selected ? const Color(0xFF4C88F8) : const Color(0xFF2A3546)),
      ),
      child: Row(
        children: [
          Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: selected ? const Color(0xFF5B97FF) : const Color(0xFF58677D), width: 1.5),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(color: Color(0xFF63A0FF), shape: BoxShape.circle),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: const TextStyle(color: CallMaskPanel._text, fontSize: 11.5, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(
                        color: enabled ? const Color(0xFF36CD8B).withOpacity(0.12) : const Color(0xFFF7A842).withOpacity(0.10),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          color: enabled ? const Color(0xFF6BDBAD) : const Color(0xFFE8B36E),
                          fontSize: 8.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Color(0xFF718096), fontSize: 9.5, height: 1.25)),
              ],
            ),
          ),
        ],
      ),
    );
    if (onTap == null || !enabled) return Opacity(opacity: enabled ? 1 : 0.62, child: content);
    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(10), child: content);
  }
}

class CallAvatar extends StatelessWidget {
  const CallAvatar({super.key, required this.bytes, required this.name, required this.size});

  final Uint8List? bytes;
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final image = bytes;
    final Widget child;
    if (image != null) {
      child = Image.memory(image, width: size, height: size, fit: BoxFit.cover, gaplessPlayback: true);
    } else {
      final trimmed = name.trim();
      final initial = trimmed.isEmpty ? '通' : trimmed.characters.first;
      child = Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF9EC0FF), Color(0xFF4D7FE8)],
          ),
        ),
        child: Text(
          initial,
          style: TextStyle(color: Colors.white, fontSize: size * 0.40, fontWeight: FontWeight.w700),
        ),
      );
    }
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size > 80 ? 3 : 2),
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0x33FFFFFF))),
      child: ClipOval(child: child),
    );
  }
}

class _CallPreviewScreen extends StatelessWidget {
  const _CallPreviewScreen({required this.config});

  final CallMaskConfig config;

  @override
  Widget build(BuildContext context) {
    final name = config.trimmedName.isEmpty ? '通话名称' : config.trimmedName;
    final Widget content;
    if (config.style == CallMaskConfig.styleIncoming) {
      content = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CallAvatar(bytes: config.avatarPng, name: name, size: 66),
          const SizedBox(height: 15),
          const Text('语音来电', style: TextStyle(color: Color(0xFF8F9AAD), fontSize: 8, letterSpacing: 1.7)),
          const SizedBox(height: 4),
          _previewName(name, 13.5, FontWeight.w600),
        ],
      );
    } else if (config.style == CallMaskConfig.styleService) {
      content = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 20,
            padding: const EdgeInsets.symmetric(horizontal: 9),
            decoration: BoxDecoration(
              color: const Color(0x223069FF),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: const Color(0x55598FFF)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 2, backgroundColor: Color(0xFF66A0FF)),
                SizedBox(width: 4),
                Text('客服热线', style: TextStyle(color: Color(0xFFA8C4FF), fontSize: 8, letterSpacing: 0.8)),
              ],
            ),
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Color(0xFF84B0FF), Color(0xFF2B60D9)]),
            ),
            child: Container(
              padding: const EdgeInsets.all(2.5),
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.black),
              child: CallAvatar(bytes: config.avatarPng, name: name, size: 60),
            ),
          ),
          const SizedBox(height: 13),
          _previewName(name, 13, FontWeight.w600),
          const SizedBox(height: 3),
          const Text('语音通话中', style: TextStyle(color: Color(0xFF828EA2), fontSize: 8.2, letterSpacing: 0.4)),
        ],
      );
    } else {
      content = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CallAvatar(bytes: config.avatarPng, name: name, size: 78),
          const SizedBox(height: 15),
          _previewName(name, 13.5, FontWeight.w500),
          const SizedBox(height: 5),
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 2.2, backgroundColor: Color(0xFF39D98A)),
              SizedBox(width: 5),
              Text('正在通话', style: TextStyle(color: Color(0xFF8A95A8), fontSize: 8.2, letterSpacing: 0.4)),
            ],
          ),
        ],
      );
    }
    return Center(child: content);
  }

  Widget _previewName(String name, double size, FontWeight weight) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: TextStyle(color: const Color(0xFFF7F9FC), fontSize: size, fontWeight: weight),
      ),
    );
  }
}
