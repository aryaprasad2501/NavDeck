import 'dart:io';
import 'package:archive/archive.dart';
import 'package:image/image.dart' as img;
import 'package:navdeck/services/sample_package_generator.dart';
import 'package:path/path.dart' as p;

void main() async {
  final pkgBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
  final pkgFile = File(r'D:\NavDeck\assets\samples\class10_starter.navdeck');
  await pkgFile.parent.create(recursive: true);
  await pkgFile.writeAsBytes(pkgBytes, flush: true);

  final decodedZip = ZipDecoder().decodeBytes(pkgBytes);
  for (final zf in decodedZip.files) {
    if (zf.isFile && zf.name.startsWith('assets/')) {
      final base = p.basename(zf.name);
      final outImg = File('D:\\NavDeck\\assets\\samples\\$base');
      await outImg.writeAsBytes(zf.content as List<int>, flush: true);
    }
  }

  final sizes = <String, int>{
    'mipmap-mdpi': 48,
    'mipmap-hdpi': 72,
    'mipmap-xhdpi': 96,
    'mipmap-xxhdpi': 144,
    'mipmap-xxxhdpi': 192,
  };

  for (final entry in sizes.entries) {
    final s = entry.value;
    final canvas = _drawDeckLauncherIcon(s);
    final pngBytes = img.encodePng(canvas);
    final outPath =
        'D:\\NavDeck\\android\\app\\src\\main\\res\\${entry.key}\\ic_launcher.png';
    await File(outPath).writeAsBytes(pngBytes, flush: true);
  }

  final previewIcon = _drawDeckLauncherIcon(256);
  final assetIconFile = File(r'D:\NavDeck\assets\icons\app_icon.png');
  await assetIconFile.parent.create(recursive: true);
  await assetIconFile.writeAsBytes(img.encodePng(previewIcon), flush: true);
}

img.Image _drawDeckLauncherIcon(int size) {
  final canvas = img.Image(width: size, height: size);
  img.fill(canvas, color: img.ColorRgb8(251, 248, 243));

  int sc(double frac) => (size * frac).round();

  img.fillRect(
    canvas,
    x1: sc(0.16),
    y1: sc(0.14),
    x2: sc(0.74),
    y2: sc(0.76),
    color: img.ColorRgb8(93, 148, 130),
    radius: sc(0.08),
  );

  img.fillRect(
    canvas,
    x1: sc(0.22),
    y1: sc(0.19),
    x2: sc(0.80),
    y2: sc(0.81),
    color: img.ColorRgb8(136, 123, 176),
    radius: sc(0.08),
  );

  img.fillRect(
    canvas,
    x1: sc(0.26),
    y1: sc(0.24),
    x2: sc(0.84),
    y2: sc(0.86),
    color: img.ColorRgb8(201, 115, 135),
    radius: sc(0.08),
  );

  final cream = img.ColorRgb8(251, 248, 243);
  img.fillRect(
    canvas,
    x1: sc(0.35),
    y1: sc(0.40),
    x2: sc(0.74),
    y2: sc(0.45),
    color: cream,
    radius: sc(0.02),
  );
  img.fillRect(
    canvas,
    x1: sc(0.35),
    y1: sc(0.53),
    x2: sc(0.66),
    y2: sc(0.58),
    color: cream,
    radius: sc(0.02),
  );
  img.fillCircle(
    canvas,
    x: sc(0.40),
    y: sc(0.70),
    radius: sc(0.045),
    color: cream,
  );

  return canvas;
}
