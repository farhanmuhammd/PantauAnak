import 'package:dio/dio.dart';

import '../../../core/network/dio_client.dart';

import '../models/journal_model.dart';

class JournalService {
  Future<List<JournalModel>> getJournals() async {
    final response = await DioClient.dio.get('/kids-journals');

    final journals = response.data['data']['journals'] as List;

    return journals.map((e) => JournalModel.fromJson(e)).toList();
  }

  Future<void> createJournal({
    required String title,
    required String caption,
    required String imagePath,
  }) async {
    final formData = FormData.fromMap({
      'title': title,
      'caption': caption,

      'image': await MultipartFile.fromFile(imagePath),
    });

    await DioClient.dio.post('/kids-journals', data: formData);
  }
}
