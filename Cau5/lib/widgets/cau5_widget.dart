import 'package:flutter/material.dart';

class FilePickerWidget extends StatelessWidget {
  final String? tenFile;
  final String? errorText;
  final VoidCallback onPick;

  const FilePickerWidget({
    super.key,
    required this.tenFile,
    required this.onPick,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: onPick,
              icon: const Icon(Icons.upload_file),
              label: const Text('Chọn Tệp CV'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                foregroundColor: Colors.black87,
              ),
            ),
            if (tenFile != null && tenFile!.isNotEmpty) ...[
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  children: [
                    const Icon(Icons.picture_as_pdf,
                        color: Colors.red, size: 18),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        tenFile!,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              errorText!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
        if (tenFile == null || tenFile!.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Text(
              'Vui lòng upload CV của bạn!',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
      ],
    );
  }
}