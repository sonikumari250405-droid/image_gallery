import 'package:flutter/material.dart';

class ImageGallery extends StatelessWidget {
  const ImageGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Image Gallery"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildImage("https://picsum.photos/200"),
                buildImage("https://picsum.photos/201"),
                buildImage("https://picsum.photos/202"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildImage(String url) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.network(
        url,
        width: 100,
        height: 100,
        fit: BoxFit.cover,
      ),
    );
  }
}