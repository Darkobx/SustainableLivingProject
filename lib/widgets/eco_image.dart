import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Image widget that supports both local assets and network URLs.
/// - If [url] starts with 'assets/' it uses Image.asset
/// - Otherwise it uses Image.network with loading + offline fallback
class EcoImage extends StatelessWidget {
  const EcoImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.icon = Icons.eco,
    this.borderRadius,
  });

  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;
  final IconData icon;
  final BorderRadius? borderRadius;

  bool get _isAsset => url.startsWith('assets/');

  @override
  Widget build(BuildContext context) {
    final Widget image = _isAsset
        ? Image.asset(
      url,
      height: height,
      width: width,
      fit: fit,
      errorBuilder: (context, error, stack) =>
          _placeholder(showSpinner: false),
    )
        : Image.network(
      url,
      height: height,
      width: width,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return _placeholder(showSpinner: true);
      },
      errorBuilder: (context, error, stack) =>
          _placeholder(showSpinner: false),
    );

    if (borderRadius == null) return image;
    return ClipRRect(borderRadius: borderRadius!, child: image);
  }

  Widget _placeholder({required bool showSpinner}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.mint.withValues(alpha: 0.6),
            AppColors.leaf.withValues(alpha: 0.4)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: borderRadius,
      ),
      alignment: Alignment.center,
      child: showSpinner
          ? const SizedBox(
        width: 26,
        height: 26,
        child: CircularProgressIndicator(
            strokeWidth: 2.5, color: Colors.white),
      )
          : Icon(icon, color: Colors.white, size: 40),
    );
  }
}
