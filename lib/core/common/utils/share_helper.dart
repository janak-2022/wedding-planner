import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

class ShareHelper {
  ShareHelper._();

  static final ShareHelper _instance = ShareHelper._();

  factory ShareHelper() => _instance;

  Future<ShareResult> shareInvitation(BuildContext context, String name, String inviteCode) async {
    final box = context.findRenderObject() as RenderBox?;

    final link = '$appLink/invite?code=$inviteCode';
    final params = ShareParams(
      text: context.strings.invitationText.format([name, link]),
      subject: context.strings.invitationSubject,
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );

    return SharePlus.instance.share(params);
  }

  Future<ShareResult> shareFile(BuildContext context, String title, String path) async {
    final box = context.findRenderObject() as RenderBox?;

    final params = ShareParams(
      subject: title,
      files: [XFile(path)],
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );

    return SharePlus.instance.share(params);
  }
}