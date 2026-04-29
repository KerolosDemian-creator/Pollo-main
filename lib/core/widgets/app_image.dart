import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pollo/core/widgets/app_shimmer.dart';

class AppImage extends StatelessWidget {
  final String url;

  const AppImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      placeholder: (context, url) => const AppShimmer(
        childWidget: ColoredBox(color: Colors.grey),
      ),
      errorWidget: (context, url, error) => const Icon(Icons.error),
    );
  }
}
