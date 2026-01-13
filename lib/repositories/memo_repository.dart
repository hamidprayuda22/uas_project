import 'package:uas_project/main.dart';
import 'package:uas_project/models/memo.dart';

class MemoRepository {
  Future<List<Memo>> getMemos() async {
    final response = await supabase.from('memos').select().order('updated_at', ascending: false);
    return (response as List)
        .map((json) => Memo.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> createMemo(Memo memo) async {
    await supabase.from('memos').insert(memo.toInsertJson());
  }

  Future<void> updateMemo(Memo memo) async {
    await supabase
        .from('memos')
        .update(memo.toUpdateJson())
        .eq('id', memo.id!);
  }
}