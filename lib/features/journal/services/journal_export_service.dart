import 'dart:io';
import 'dart:typed_data';

import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class JournalExportService {
  Future<String> saveImage(Uint8List bytes) async {
    final result = await ImageGallerySaverPlus.saveImage(
      bytes,
      quality: 100,
      name: 'journal_${DateTime.now().millisecondsSinceEpoch}',
    );

    return result.toString();
  }

  Future<void> shareImage(Uint8List bytes) async {
    final directory = await getTemporaryDirectory();

    final file = File('${directory.path}/journal_share.png');

    await file.writeAsBytes(bytes);

    await Share.shareXFiles([XFile(file.path)]);
  }
}
