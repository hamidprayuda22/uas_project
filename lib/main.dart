import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'memo_list_page.dart';  

final supabase = Supabase.instance.client;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://ejfdrulkppfnzynipkab.supabase.co',
    anonKey: 'sb_publishable_0dcegxSd0bbxswV2gRiJcw_jXiuSH7V',
  );
  runApp(
    ProviderScope(
      child: MaterialApp(
        title: 'Memo App',
        home: MemoListPage(),
      ),
    ),
  );
}