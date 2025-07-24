import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

class ShareHelper {
  ShareHelper._();

  static final ShareHelper _instance = ShareHelper._();

  factory ShareHelper() => _instance;

  String generateInvitationLink(String inviteCode) {
    return '$appLink/invite?code=$inviteCode';
  }

  Future<void> copyInvitationLinkToClipboard(
    BuildContext context,
    String inviteCode,
  ) async {
    final link = generateInvitationLink(inviteCode);
    await Clipboard.setData(ClipboardData(text: link));
    context.strings.invitationCodeCopied.showToast();
  }

  Future<ShareResult> shareInvitation(
    BuildContext context,
    String name,
    String inviteCode,
  ) async {
    final box = context.findRenderObject() as RenderBox?;
    final link = generateInvitationLink(inviteCode);

    final params = ShareParams(
      text: context.strings.invitationText.format([name, link]),
      subject: context.strings.invitationSubject,
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );

    return SharePlus.instance.share(params);
  }

  Future<ShareResult> shareFile(
    BuildContext context,
    String title,
    String path,
  ) async {
    final box = context.findRenderObject() as RenderBox?;

    final params = ShareParams(
      subject: title,
      files: [XFile(path)],
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );

    return SharePlus.instance.share(params);
  }

  Future<ShareResult> inviteCollaborator(
    BuildContext context,
    String name,
    String inviteCode,
  ) async => shareInvitation(context, name, inviteCode);
}
