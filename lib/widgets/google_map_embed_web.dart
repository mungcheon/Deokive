import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

Widget googleMapEmbed(Uri uri) => HtmlElementView.fromTagName(
      key: ValueKey(uri),
      tagName: 'iframe',
      onElementCreated: (element) {
        final frame = element as web.HTMLIFrameElement;
        frame.title = 'Google Maps';
        frame.referrerPolicy = 'strict-origin-when-cross-origin';
        frame.style
          ..width = '100%'
          ..height = '100%'
          ..border = '0';
        frame.src = uri.toString();
      },
    );
