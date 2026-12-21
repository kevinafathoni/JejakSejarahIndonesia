import 'package:flutter/material.dart';

import 'app_image.dart';

/// Menampilkan satu gambar dalam dialog besar yang bisa di-zoom.
void showImageDialog(BuildContext context, String path) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: InteractiveViewer(
        child: Image.asset(path, fit: BoxFit.contain),
      ),
    ),
  );
}

/// Galeri foto yang bisa digeser seperti halaman produk di marketplace.
class ImageSlider extends StatefulWidget {
  final List<String> images;
  final double height;
  final void Function(int index)? onTap;

  const ImageSlider({
    super.key,
    required this.images,
    this.height = 300,
    this.onTap,
  });

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final total = widget.images.length;
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: total,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) => GestureDetector(
              onTap: widget.onTap == null ? null : () => widget.onTap!(i),
              child: AppImage(widget.images[i]),
            ),
          ),
          Positioned(
            right: 14,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(130),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_index + 1}/$total',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                total,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _index ? 20 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: i == _index ? Colors.white : Colors.white54,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
