import 'package:dot_navigation_bar/dot_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:pryandroid/utils/value_listener.dart';
import 'package:pryandroid/utils/city_model.dart';
import 'package:pryandroid/utils/attribute_app.dart';
import 'package:vector_math/vector_math_64.dart' show radians;
import 'package:pryandroid/screens/detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _selectedTab = _SelectedTab.home;
  final rowHeight = 282.0;

  void _handleIndexChanged(int i) {
    setState(() {
      _selectedTab = _SelectedTab.values[i];
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        actions: [
          ValueListenableBuilder(
            valueListenable: ValueListener.isDark,
            builder: (context, value, child) {
              return value
                  ? IconButton(
                      icon: const Icon(Icons.nightlight),
                      onPressed: () {
                        ValueListener.isDark.value = false;
                      },
                    )
                  : IconButton(
                      icon: const Icon(Icons.sunny),
                      onPressed: () {
                        ValueListener.isDark.value = true;
                      },
                    );
            },
          )
        ],
      ),

      drawer: const Drawer(),

      body: ListView.builder(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        itemCount: cities.length,
        itemBuilder: (context, i) => Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: _HeroRowWrapper(index: i),
        ),
      ),

      bottomNavigationBar: DotNavigationBar(
        backgroundColor: scheme.primary,
        enableFloatingNavBar: false,
        margin: const EdgeInsets.only(left: 10, right: 10),
        currentIndex: _SelectedTab.values.indexOf(_selectedTab),
        dotIndicatorColor: scheme.onPrimary,
        unselectedItemColor: scheme.primary.withOpacity(0.40),
        splashBorderRadius: 50,
        onTap: _handleIndexChanged,
        items: [
          DotNavigationBarItem(
            icon: const Icon(Icons.home_rounded),
            selectedColor: scheme.onSecondary,
          ),
          DotNavigationBarItem(
            icon: const Icon(Icons.favorite_rounded),
            selectedColor: scheme.onSecondary,
          ),
          DotNavigationBarItem(
            icon: const Icon(Icons.search_rounded),
            selectedColor: scheme.onSecondary,
          ),
          DotNavigationBarItem(
            icon: const Icon(Icons.person_rounded),
            selectedColor: scheme.onSecondary,
          ),
        ],
      ),
    );
  }
}

class _HeroRowWrapper extends StatelessWidget {
  final int index;
  const _HeroRowWrapper({required this.index});

  @override
  Widget build(BuildContext context) {
    return _buildCityRow(context, cities[index]);
  }

  Widget _buildCityRow(BuildContext context, CityModel city) {
    final scheme = Theme.of(context).colorScheme;
    const rowHeight = 282.0;

    return SizedBox(
      height: rowHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: const Offset(-10, 0),
            child: Transform(
              alignment: FractionalOffset.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.01)
                ..rotateY(radians(1.5)),
              child: Container(
                height: 216,
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: scheme.primary.withOpacity(0.4), 
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(-44, 0),
            child: Transform(
              alignment: FractionalOffset.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.01)
                ..rotateY(radians(8)),
              child: Container(
                height: 188,
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  color: scheme.primary.withOpacity(0.4), 
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                ),
              ),
            ),
          ),
          Row(
            children: [
              Transform.translate(
                offset: const Offset(-30, 0),
                child: Hero(
                  tag: city.name,
                  child: Image.asset(
                    city.image,
                    width: rowHeight,
                    height: rowHeight,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              margin: const EdgeInsets.only(right: 58),
              padding: const EdgeInsets.symmetric(vertical: 34),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AttributeWidget(
                    progress: city.concurrido,
                    child: Image.asset(speed),
                  ),
                  AttributeWidget(
                    progress: city.interes,
                    child: Image.asset(heart),
                  ),
                  AttributeWidget(
                    progress: city.belleza,
                    child: Image.asset(knife),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    height: 32,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(hero: city),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: scheme.onPrimary, width: 1),
                        backgroundColor: scheme.surface,
                        foregroundColor: scheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                      ),
                      child: const Text('See Details', style: TextStyle(fontSize: 12)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _SelectedTab { home, favorite, search, person }
