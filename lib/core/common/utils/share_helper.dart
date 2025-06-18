import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

class ShareHelper {
  ShareHelper._();

  static final ShareHelper _instance = ShareHelper._();

  factory ShareHelper() => _instance;

  Future<ShareResult> shareInvitation(BuildContext context, String inviteCode) async {
    final link = '$ekAppLink/invite?code=$inviteCode';

    final box = context.findRenderObject() as RenderBox?;

    final params = ShareParams(
      text: 'Join me! Use this link: $link',
      subject: 'Invitation to join our app',
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );

    return SharePlus.instance.share(params);
  }
}