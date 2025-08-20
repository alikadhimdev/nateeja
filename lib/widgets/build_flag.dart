import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BuildFlag extends StatelessWidget {
  final String teamName;
  final String flagImage;
  const BuildFlag({super.key, required this.teamName, required this.flagImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 60,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 30,
            child: ClipOval(child: MyFlag(imageUrl: flagImage)),
          ),
          const SizedBox(height: 5),
          Text(
            teamName,
            softWrap: true,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class MyFlag extends StatelessWidget {
  final String imageUrl;
  const MyFlag({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    if (imageUrl.toLowerCase().endsWith('.svg')) {
      return SvgPicture.network(
        imageUrl,
        width: 60,
        height: 60,
        fit: BoxFit.contain,
        placeholderBuilder: (context) => _buildPlaceholder(),
        colorFilter: null,
      );
    } else if (imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://') && imageUrl.endsWith("png") ||
        imageUrl.endsWith("jpg") ||
        imageUrl.endsWith("jpeg") ||
        imageUrl.endsWith("gif")) {
      return Image.network(imageUrl, width: 60, height: 60, fit: BoxFit.cover);
    } else {
      return Image.asset(imageUrl, width: 60, height: 60, fit: BoxFit.cover);
    }
  }
}

Widget _buildPlaceholder() {
  return Container(
    width: 60,
    height: 60,
    color: Colors.grey[200],
    child: const Icon(Icons.flag, color: Colors.grey),
  );
}
