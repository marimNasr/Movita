import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher_string.dart';

Future<bool?> showTMDBApprovalDialog(
  BuildContext context,
  String approvalUrl,
  String token,
) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text('TMDB Authentication'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('To continue, you need to approve this app on TMDB:'),
            const SizedBox(height: 16),
            const Text(
              '1. Tap "Open Browser" or copy the URL\n'
              '2. Log in to TMDB and approve\n'
              '3. Return here and tap "Continue"',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
              child: SelectableText(
                approvalUrl,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.open_in_browser, size: 16),
                    label: const Text('Open Browser'),
                    onPressed: () async {
                      // Option 1: If url_launcher is added, uncomment:
                      final url = approvalUrl.trim();

                      if (await canLaunchUrlString(url)) {
                        await launchUrlString(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      } else {
                        print("CANNOT OPEN URL: $url");
                      }

                      // // Option 2: Copy to clipboard automatically
                      // await Clipboard.setData(ClipboardData(text: approvalUrl));
                      // if (context.mounted) {
                      //   CustomSnackBar.show(
                      //     context,
                      //     message:
                      //         'URL copied to clipboard! Open your browser and paste it.',
                      //   );
                      // }
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.copy),
                  tooltip: 'Copy URL',
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: approvalUrl));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('URL copied!')),
                      );
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('I\'ve Approved - Continue'),
        ),
      ],
    ),
  );
}
