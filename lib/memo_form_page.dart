import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'layouts/index.dart';
import '../providers/memo_provider.dart';
import '../models/memo.dart';

class MemoFormPage extends ConsumerStatefulWidget {
  final Memo? memo;
  const MemoFormPage({super.key, this.memo});

  @override
  ConsumerState<MemoFormPage> createState() => _MemoFormPageState();
}

class _MemoFormPageState extends ConsumerState<MemoFormPage> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.memo != null) {
      _titleController.text = widget.memo!.title;
      _contentController.text = widget.memo!.content ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(  
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.memo == null ? 'Tambah Memo' : 'Edit Memo',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.grey),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  FormCard(
                    title: 'Judul Memo',
                    controller: _titleController,
                    color: const Color(0xFFFFD1DC),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Judul wajib';
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  FormCard(
                    title: 'Isi Memo',
                    controller: _contentController,
                    color: const Color(0xFFB3D9FF),
                    maxLines: 5,
                    hintText: 'Tulis catatanmu...',
                  ),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _saveMemo,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        elevation: 10,
                        shadowColor: Colors.deepPurple.withOpacity(0.3),
                      ),
                      child: Text(
                        widget.memo == null ? 'Tambah Memo' : 'Update Memo',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveMemo() async {
    if (_formKey.currentState!.validate()) {
      final memo = Memo(
        id: widget.memo?.id,                
        title: _titleController.text.trim(),
        content: _contentController.text.trim().isEmpty
        ? null
        : _contentController.text.trim(),
      updatedAt: DateTime.now(),
    );

    if (widget.memo == null) {
      await ref.read(memoNotifierProvider.notifier).create(memo);
    } else {
      await ref.read(memoNotifierProvider.notifier).update(memo);
    }
    if (mounted) Navigator.pop(context);
    }
  }
}