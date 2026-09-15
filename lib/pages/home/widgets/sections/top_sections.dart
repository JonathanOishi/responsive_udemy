import 'package:flutter/material.dart';
import 'package:responsive_udemy/pages/home/widgets/sections/custom_Search_field.dart';

class TopSections extends StatelessWidget {
  const TopSections({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;

        if (maxWidth >= 1150) {
          return AspectRatio(
            aspectRatio: 3.4,
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 3.2,
                  child: Image.network(
                    "https://xdev.asia/storage/uploads/2026/03/flutter-banner-v2.png",
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: 50,
                  top: 50,
                  child: Card(
                    color: Colors.black,
                    elevation: 8,
                    child: Container(
                      width: 500,
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          Text(
                            'Aprenda Flutter com este curso',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Bora Aprender Flutter com professor Jonathan Oishi! Curso por apenas r\$22,90, QUalidade Garantida',
                          ),
                          const SizedBox(height: 16),
                          CustomSearchField(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return Container();
      },
    );
  }
}
