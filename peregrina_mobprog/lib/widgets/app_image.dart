import 'package:material_ui/material_ui.dart';

/// Lab 3A Enhancement 1: one place that decides how to load an image.
///
/// - starts with http:// or https://  -> Image.network
/// - anything else                     -> Image.asset
/// - null or empty                     -> [fallback]
/// - fails to load (bad URL, no file)  -> [fallback]
///
/// PostCard, UserAvatar, CustomInformation and the Profile screen all use
/// this, so every screen handles asset and network images the same way.
bool isNetworkUrl(String url) =>
    url.startsWith('http://') || url.startsWith('https://');

/// True when there is something to try loading.
bool hasImageUrl(String? url) => url != null && url.trim().isNotEmpty;

/// For widgets that need an ImageProvider (CircleAvatar, DecorationImage).
/// Returns null when there is no URL, so the caller shows its fallback.
ImageProvider? imageProviderFor(String? url) {
  if (!hasImageUrl(url)) return null;
  final u = url!.trim();
  return isNetworkUrl(u) ? NetworkImage(u) : AssetImage(u);
}

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.url,
    required this.fallback,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final String? url;
  final Widget fallback;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (!hasImageUrl(url)) return fallback;
    final u = url!.trim();
    Widget onError(BuildContext context, Object error, StackTrace? stack) =>
        fallback;

    if (isNetworkUrl(u)) {
      return Image.network(
        u,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: onError,
        // Show a light box with a spinner while a network image downloads.
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : Container(
                width: width,
                height: height,
                color: const Color(0xFFE7EEEC),
                alignment: Alignment.center,
                child: const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
      );
    }
    return Image.asset(
      u,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: onError,
    );
  }
}
