import 'package:dio/dio.dart';
import 'package:open_file/open_file.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {
  // Private constructor
  Utils._();

  // Singleton instance
  static final Utils _instance = Utils._();

  // Getter to access the instance
  factory Utils() => _instance;

  Future<void> onOpenDocument(String path) async {
    if (path.isEmpty) {
      logger.fine('Document path is empty');
      return;
    }

    logger.fine('DOCUMENT: $path');

    try {
      if (path.startsWith('http://') || path.startsWith('https://')) {
        final Uri uri = Uri.parse(path);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          logger.fine('Could not launch remote URL: $path');
        }
      } else {
        final result = await OpenFile.open(path);
        if (result.type != ResultType.done) {
          logger.fine('Error opening local PDF: ${result.message}');
        }
      }
    } catch (e) {
      logger.fine('Error opening document: $e');
    }
  }

  Future<void> openDialer(String mobile) async {
    final uri = Uri(scheme: 'tel', path: mobile);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      logger.fine('Could not launch dialer for: $uri');
    }
  }

  Future<void> openMail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      logger.fine('Could not launch dialer for: $uri');
    }
  }

  Future<void> onLinkTap(String? url, _, _) async {
    if (url == null || url.isEmpty) return;

    final uri = Uri.tryParse(url.replaceAll('"', ''));
    if (uri == null) return;

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } catch (_) {}
  }
}
