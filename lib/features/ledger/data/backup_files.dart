import 'dart:convert';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:senfy/core/failures.dart';

class BackupFiles {
  const BackupFiles({this.filenamePrefix = 'senfy'});

  final String filenamePrefix;

  Future<bool> save(String source) async {
    final filename =
        '$filenamePrefix-${DateTime.now().toIso8601String().replaceAll(':', '-')}.json';
    // Android's Storage Access Framework also confirms that the write completed.
    if (Platform.isAndroid) {
      return await const MethodChannel('senfy/backup').invokeMethod<bool>(
            'save',
            {'filename': filename, 'content': source},
          ) ??
          false;
    }
    if (Platform.isIOS) {
      final directory = await getApplicationDocumentsDirectory();
      await File('${directory.path}/$filename')
          .writeAsString(source, flush: true);
      return true; // Visible in Files > On My iPhone > Senfy.
    }
    final location = await getSaveLocation(suggestedName: filename);
    if (location == null) {
      return false;
    }
    await XFile.fromData(
      utf8.encode(source),
      mimeType: 'application/json',
      name: filename,
    ).saveTo(location.path);
    return true;
  }

  Future<String?> open() async {
    const type = XTypeGroup(
      label: 'Senfy backup',
      extensions: ['json'],
      uniformTypeIdentifiers: ['public.json'],
      mimeTypes: ['application/json'],
    );
    final file = await openFile(acceptedTypeGroups: [type]);
    if (file == null) {
      return null;
    }
    if (await file.length() > 20 * 1024 * 1024) {
      throw const DomainFailure(.backup);
    }
    return file.readAsString();
  }
}
