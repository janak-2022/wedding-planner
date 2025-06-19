import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppLinkService {
  final RouterStateNotifier _routerState;
  final AppLinks _appLinks = AppLinks();

  StreamSubscription<Uri?>? _linkSubscription;

  AppLinkService(this._routerState);

  Future<void> init() async {
    await _handleInitialLink();
    _listenLinkStream();
  }

  Future<void> _handleInitialLink() async {
    try {
      final Uri? initial = await _appLinks.getInitialLink();
      if (initial != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _processLink(initial);
        });
      }
    } catch (err, st) {
      logger.fine('AppLinkService: error fetching initial link: $err\n$st');
    }
  }

  void _listenLinkStream() {
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (Uri? uri) {
        if (uri != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _processLink(uri);
          });
        }
      },
      onError: (dynamic err, dynamic st) {
        logger.fine('AppLinkService: stream error: $err\n$st');
      },
    );
  }

  void _processLink(Uri uri) {
    final appLinkData = AppLinkData(
      appLink: uri,
      segment: _extractSegment(uri),
      token: uri.queryParameters['token'],
    );

    final fbData = FireBaseData(type: FirebaseType.appLink, appLink: appLinkData);

    _routerState.updateRoutePath(uri.path + (uri.hasQuery ? '?${uri.query}' : ''), message: fbData);
  }

  AppLinkType _extractSegment(Uri uri) {
    final appLink = AppLinkType.values.firstWhereOrNull((e) => e.value == uri.pathSegments.last);
    return appLink ?? AppLinkType.none;
  }

  /// Cleanup to avoid memory leaks
  void dispose() {
    _linkSubscription?.cancel();
  }
}
