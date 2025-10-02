import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ProductImageWidget extends StatefulWidget {
  final String? imageName;
  final double size;
  const ProductImageWidget({super.key, required this.imageName, this.size = 48});

  @override
  State<ProductImageWidget> createState() => _ProductImageWidgetState();
}

class _ProductImageWidgetState extends State<ProductImageWidget> {
  File? file;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (widget.imageName == null) return;
    final dir = await getApplicationDocumentsDirectory();
    final f = File(p.join(dir.path, widget.imageName!));
    if (await f.exists()) {
      setState(() => file = f);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: file != null
          ? Image.file(file!, width: s, height: s, fit: BoxFit.cover)
          : Container(
              width: s,
              height: s,
              color: Colors.grey.shade200,
              child: const Icon(Icons.image_not_supported, size: 20),
            ),
    );
  }
}
