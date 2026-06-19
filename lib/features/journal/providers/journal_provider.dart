import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/journal_model.dart';
import '../services/journal_service.dart';

final journalProvider = NotifierProvider<JournalProvider, List<JournalModel>>(
  JournalProvider.new,
);

class JournalProvider extends Notifier<List<JournalModel>> {
  final _service = JournalService();

  @override
  List<JournalModel> build() {
    return [];
  }

  Future<void> loadJournals() async {
    state = await _service.getJournals();
  }
}
