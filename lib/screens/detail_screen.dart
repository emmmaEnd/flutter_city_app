import 'package:flutter/material.dart';
import 'package:pryandroid/utils/hero_model.dart';

class DetailScreen extends StatelessWidget {
  final CityModel hero;
  const DetailScreen({Key? key, required this.hero}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        title: const Text('Overview'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        children: [
          Item(image: hero.image, heroTag: hero.name),
          const SizedBox(height: 8),
          Text(
            hero.name,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            hero.description,
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: scheme.onSurface.withOpacity(0.90),
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }
}

class Item extends StatelessWidget {
  final String image;
  final String? heroTag;

  const Item({Key? key, required this.image, this.heroTag}) : super(key: key);

  bool get _isUrl => image.startsWith('http');

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final img = _isUrl
        ? Image.network(
            image,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.broken_image, color: scheme.onSurface, size: 80),
          )
        : Image.asset(
            image,
            fit: BoxFit.contain,
          );

    return Padding(
      padding: const EdgeInsets.all(28.0),
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
                decoration: BoxDecoration(
                  color: scheme.primary.withOpacity(0.12),
                  borderRadius: const BorderRadius.all(Radius.circular(28)),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: scheme.primary.withOpacity(0.08),
                  borderRadius: const BorderRadius.all(Radius.circular(28)),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: scheme.primary.withOpacity(0.30),
                  borderRadius: const BorderRadius.all(Radius.circular(28)),
                ),
                child: const Padding(padding: EdgeInsets.all(8)),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: heroTag != null ? Hero(tag: heroTag!, child: img) : img,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
