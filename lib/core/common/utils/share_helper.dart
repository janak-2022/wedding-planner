import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

class ShareHelper {
  ShareHelper._();

  static final ShareHelper instance = ShareHelper._();

  late BuildContext _context;

  void init(BuildContext context) {
    _context = context;
  }

  String _generateLink(String path, [Map<String, String>? query]) {
    return Uri.parse(
      appLink,
    ).replace(path: path, queryParameters: query).toString();
  }

  Future<void> _copyLinkToClipboard({
    required String path,
    Map<String, String>? query,
    required String toastMessage,
  }) async {
    final link = _generateLink(path, query);
    await Clipboard.setData(ClipboardData(text: link));
    toastMessage.showToast();
  }

  Future<void> _copyTextToClipboard({
    required String text,
    required String toastMessage,
  }) async {
    await Clipboard.setData(ClipboardData(text: text.trim()));
    toastMessage.showToast();
  }

  Future<ShareResult> _shareText({
    required String text,
    String? subject,
  }) async {
    final box = _context.findRenderObject() as RenderBox?;
    final position = box!.localToGlobal(Offset.zero) & box.size;

    return SharePlus.instance.share(
      ShareParams(
        text: text,
        subject: subject,
        sharePositionOrigin: position,
      ),
    );
  }

  Future<ShareResult> shareFile(String title, String path) async {
    final box = _context.findRenderObject() as RenderBox?;
    final position = box!.localToGlobal(Offset.zero) & box.size;

    return SharePlus.instance.share(
      ShareParams(
        subject: title,
        files: [XFile(path)],
        sharePositionOrigin: position,
      ),
    );
  }

  String generateInvitationLink(String code) =>
      _generateLink('/${RoutesNames.invite}', {pInviteCode: code});

  String generateReferralLink(String code) =>
      _generateLink('/${RoutesNames.invite}', {pReferralCode: code});

  String generateTipsLink(String id) =>
      _generateLink('/${RoutesNames.usefulInformation}/$id');

  String generateBlogsLink(String id) =>
      _generateLink('/${RoutesNames.blogs}/$id');

  Future<ShareResult> invite(String name, String code) {
    final message = _context.strings.invitationText.format([
      name,
      generateInvitationLink(code),
    ]);

    return _shareText(
      text: message,
      subject: _context.strings.invitationSubject,
    );
  }

  Future<ShareResult> refer(String name, String code) {
    final message = _context.strings.referralText.format([
      name,
      generateReferralLink(code),
    ]);

    return _shareText(
      text: message,
      subject: _context.strings.referralSubject,
    );
  }

  Future<void> copyText(String code, String message) {
    return _copyTextToClipboard(text: code, toastMessage: message);
  }

  Future<ShareResult> shareTips(String title, String id) {
    final message = _context.strings.shareTipText.format([
      generateTipsLink(id),
    ]);

    return _shareText(text: message.trim());
  }

  Future<ShareResult> shareBlogs(String title, String id) {
    final message = _context.strings.shareBlogText.format([
      generateBlogsLink(id),
    ]);

    return _shareText(text: message.trim());
  }
}
