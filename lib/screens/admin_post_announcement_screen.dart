import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:single_mothers/widgets/buttons.dart';

class AdminPostAnnouncementScreen extends StatelessWidget {
  final String title;
  final String body;
  final bool anonymous;
  final String? imageFilename;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onBodyChanged;
  final ValueChanged<bool> onAnonymousChanged;
  final ValueChanged<({Uint8List bytes, String filename})> onImagePicked;
  final VoidCallback onClearImage;
  final VoidCallback onSubmit;
  final VoidCallback onHome;
  final VoidCallback onLogout;
  final bool isSubmitEnabled;
  final String? titleError;
  final String? bodyError;
  final String? message;
  final VoidCallback clearMessage;

  const AdminPostAnnouncementScreen({
    required this.title,
    required this.body,
    required this.anonymous,
    required this.imageFilename,
    required this.onTitleChanged,
    required this.onBodyChanged,
    required this.onAnonymousChanged,
    required this.onImagePicked,
    required this.onClearImage,
    required this.onSubmit,
    required this.onHome,
    required this.onLogout,
    required this.isSubmitEnabled,
    required this.titleError,
    required this.bodyError,
    required this.message,
    required this.clearMessage,
    super.key,
  });

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;

    onImagePicked((
      bytes: await file.readAsBytes(),
      filename: file.name,
    ));
  }

  @override
  Widget build(BuildContext context) {
    if (message != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(message!)),
          );
      });
      clearMessage();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Post announcement',
          style: TextStyle(fontSize: 30),
        ),
        actions: [
          HomeButton(onPressed: onHome),
          LogoutButton(onPressed: onLogout),
        ],
      ),
      body: SafeArea(
        child: SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        TextFormField(
                          initialValue: title,
                          onChanged: onTitleChanged,
                          textInputAction: TextInputAction.next,
                          style: const TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Title',
                            errorText: titleError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: body,
                          onChanged: onBodyChanged,
                          keyboardType: TextInputType.multiline,
                          maxLines: 10,
                          minLines: 6,
                          style: const TextStyle(fontSize: 21),
                          decoration: InputDecoration(
                            labelText: 'Body',
                            alignLabelWithHint: true,
                            errorText: bodyError,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'Post anonymously',
                            style: TextStyle(fontSize: 18),
                          ),
                          value: anonymous,
                          onChanged: onAnonymousChanged,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: _pickImage,
                              child: Text(
                                imageFilename == null ? 'Pick image' : 'Change image',
                              ),
                            ),
                            if (imageFilename != null) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  imageFilename!,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 12),
                              IconButton(
                                onPressed: onClearImage,
                                icon: const Icon(Icons.close),
                                tooltip: 'Remove image',
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: PrimaryActionButton(
                    onPressed: isSubmitEnabled ? onSubmit : null,
                    text: 'Post',
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}