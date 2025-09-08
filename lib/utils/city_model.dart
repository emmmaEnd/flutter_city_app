import 'package:flutter/material.dart';

class CityModel {
  final String name;
  final String image;
  final double concurrido, interes, belleza;
  final String description;

  CityModel({
    required this.name,
    required this.image,
    required this.description,
    required this.concurrido,
    required this.interes,
    required this.belleza,
  });
}

final List<CityModel> cities = [
  CityModel(
    name: 'Londres',
    image: 'assets/bigben.png',
    description: 'Ciudad de Reino Unido',
    concurrido: 16.0,
    interes: 40.0,
    belleza: 65.0,
  ),
  CityModel(
    name: 'Paris',
    image: 'assets/eifel.png',
    description: 'Ciudad de francia',
    concurrido: 25.0,
    interes: 50.0,
    belleza: 75.0,
  ),
  CityModel(
    name: 'Pisa',
    image: 'assets/pisatower.png',
    description: 'Ciudad de Italia',
    concurrido: 10.0,
    interes: 80.0,
    belleza: 80.0,
  ),
];