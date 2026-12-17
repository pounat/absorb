import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../services/bookorbit_mapper.dart';

/// Known by its address alone. The headers are a new map with every build,
/// which had each logo downloaded again every time it was drawn.
class _LogoLoader extends SvgNetworkLoader {
  const _LogoLoader(super.url, {super.headers});

  @override
  int get hashCode => url.hashCode;

  @override
  bool operator ==(Object other) => other is _LogoLoader && other.url == url;
}

/// The logo BookOrbit keeps for a place a book's rating came from.
class ProviderLogo extends StatelessWidget {
  const ProviderLogo({super.key, required this.url, required this.headers, required this.mark});

  final String url;
  final Map<String, String>? headers;

  /// Letters for when there is no logo to be had.
  final Widget mark;

  static String address(String server, String icon) =>
      '${server.replaceAll(RegExp(r'/+$'), '')}/assets/provider-icons/$icon';

  /// Has the logos for [item]'s ratings here before they are drawn.
  static void warm(String server, Map<String, String>? headers, Map<String, dynamic> item) {
    final bo = item['bookOrbit'];
    if (bo is! Map) return;
    final icons = {
      'audible',
      for (final b in BookOrbitMapper.providerBadges(bo['providerIds'] as Map?, bo['communityRatings'] as List?))
        b['key'] as String,
    }.map((key) => BookOrbitMapper.providerBadge(key)['icon']).whereType<String>();
    for (final icon in icons) {
      unawaited(_LogoLoader(address(server, icon), headers: headers)
          .loadBytes(null)
          .then((_) {}, onError: (_) {}));
    }
  }

  @override
  Widget build(BuildContext context) => SvgPicture(
        _LogoLoader(url, headers: headers),
        width: 14,
        height: 14,
        placeholderBuilder: (_) => const SizedBox.shrink(),
        errorBuilder: (_, __, ___) => mark,
      );
}
