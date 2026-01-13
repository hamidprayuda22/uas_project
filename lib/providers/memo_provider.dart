import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/memo.dart';
import '../repositories/memo_repository.dart';

final memoRepositoryProvider = Provider<MemoRepository>((ref) => MemoRepository());

final memosProvider = FutureProvider<List<Memo>>((ref) async {
  final repo = ref.watch(memoRepositoryProvider);
  return repo.getMemos();
});

final memoNotifierProvider = NotifierProvider<MemoNotifier, List<Memo>>(() {
  return MemoNotifier();
});

class MemoNotifier extends Notifier<List<Memo>> {
  late MemoRepository repository;

  @override
  List<Memo> build() {
    repository = ref.watch(memoRepositoryProvider);
    return [];
  }

  Future<void> refresh() async {
    final memos = await repository.getMemos();
    state = memos;
  }

  Future<void> create(Memo memo) async {
    await repository.createMemo(memo);
    await refresh();
  }

  Future<void> update(Memo memo) async {
    await repository.updateMemo(memo);
    await refresh();
  }
}