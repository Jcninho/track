import 'package:drift/drift.dart';
import 'app_database.dart';

final List<FoodsTableCompanion> initialSeedFoods = [
  // =====================================================
  // FÉCULENTS ET CÉRÉALES
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Riz blanc cuit',
    kcalPer100g: 130,
    proteinPer100g: 2.7,
    carbsPer100g: 28.0,
    fatPer100g: 0.3,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Attiéké préparé',
    kcalPer100g: 150,
    proteinPer100g: 1.5,
    carbsPer100g: 35.0,
    fatPer100g: 0.2,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Garri sec',
    kcalPer100g: 360,
    proteinPer100g: 1.5,
    carbsPer100g: 86.0,
    fatPer100g: 0.5,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Pain baguette',
    kcalPer100g: 270,
    proteinPer100g: 9.0,
    carbsPer100g: 56.0,
    fatPer100g: 1.5,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Pâtes cuites',
    kcalPer100g: 157,
    proteinPer100g: 5.8,
    carbsPer100g: 30.9,
    fatPer100g: 0.9,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Foutou igname préparé',
    kcalPer100g: 120,
    proteinPer100g: 1.5,
    carbsPer100g: 28.0,
    fatPer100g: 0.2,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Igname bouillie',
    kcalPer100g: 116,
    proteinPer100g: 1.5,
    carbsPer100g: 27.5,
    fatPer100g: 0.1,
    category: 'Féculents',
  ),
  FoodsTableCompanion.insert(
    name: 'Patate douce cuite',
    kcalPer100g: 86,
    proteinPer100g: 1.6,
    carbsPer100g: 20.1,
    fatPer100g: 0.1,
    category: 'Féculents',
  ),

  // =====================================================
  // ALIMENTS FRITS ET PRÉPARATIONS LOCALES
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Alloco (plantain frit)',
    kcalPer100g: 255,
    proteinPer100g: 1.5,
    carbsPer100g: 37.0,
    fatPer100g: 11.0,
    category: 'Préparations locales',
  ),
  FoodsTableCompanion.insert(
    name: 'Chips de banane plantain',
    kcalPer100g: 520,
    proteinPer100g: 2.0,
    carbsPer100g: 58.0,
    fatPer100g: 32.0,
    category: 'Préparations locales',
  ),
  FoodsTableCompanion.insert(
    name: 'Banane plantain bouillie',
    kcalPer100g: 116,
    proteinPer100g: 1.3,
    carbsPer100g: 31.0,
    fatPer100g: 0.2,
    category: 'Préparations locales',
  ),

  // =====================================================
  // FRUITS ET MATIÈRES GRASSES VÉGÉTALES
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Avocat',
    kcalPer100g: 160,
    proteinPer100g: 2.0,
    carbsPer100g: 8.5,
    fatPer100g: 14.7,
    category: 'Fruits',
  ),
  FoodsTableCompanion.insert(
    name: 'Banane douce',
    kcalPer100g: 89,
    proteinPer100g: 1.1,
    carbsPer100g: 22.8,
    fatPer100g: 0.3,
    category: 'Fruits',
  ),
  FoodsTableCompanion.insert(
    name: 'Noix de coco fraîche',
    kcalPer100g: 354,
    proteinPer100g: 3.3,
    carbsPer100g: 15.2,
    fatPer100g: 33.5,
    category: 'Fruits',
  ),
  FoodsTableCompanion.insert(
    name: 'Noix de coco séchée',
    kcalPer100g: 660,
    proteinPer100g: 7.0,
    carbsPer100g: 24.0,
    fatPer100g: 65.0,
    category: 'Fruits',
  ),
  FoodsTableCompanion.insert(
    name: 'Mangue',
    kcalPer100g: 60,
    proteinPer100g: 0.8,
    carbsPer100g: 15.0,
    fatPer100g: 0.4,
    category: 'Fruits',
  ),

  // =====================================================
  // FRUITS À COQUE, GRAINES ET OLÉAGINEUX
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Arachides grillées',
    kcalPer100g: 585,
    proteinPer100g: 25.0,
    carbsPer100g: 21.0,
    fatPer100g: 49.0,
    category: 'Oléagineux',
  ),
  FoodsTableCompanion.insert(
    name: 'Noix de cajou',
    kcalPer100g: 553,
    proteinPer100g: 18.0,
    carbsPer100g: 30.0,
    fatPer100g: 44.0,
    category: 'Oléagineux',
  ),
  FoodsTableCompanion.insert(
    name: 'Graines de sésame',
    kcalPer100g: 573,
    proteinPer100g: 18.0,
    carbsPer100g: 23.0,
    fatPer100g: 50.0,
    category: 'Oléagineux',
  ),

  // =====================================================
  // PRODUITS LAITIERS
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Lait entier en poudre',
    kcalPer100g: 496,
    proteinPer100g: 26.0,
    carbsPer100g: 38.0,
    fatPer100g: 27.0,
    category: 'Produits laitiers',
  ),

  // =====================================================
  // VIANDES, POISSONS ET ŒUFS
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Blanc de poulet grillé',
    kcalPer100g: 165,
    proteinPer100g: 31.0,
    carbsPer100g: 0.0,
    fatPer100g: 3.6,
    category: 'Viandes & Poissons',
  ),
  FoodsTableCompanion.insert(
    name: 'Porc grillé',
    kcalPer100g: 250,
    proteinPer100g: 27.0,
    carbsPer100g: 0.0,
    fatPer100g: 15.0,
    category: 'Viandes & Poissons',
  ),
  FoodsTableCompanion.insert(
    name: 'Poisson braisé',
    kcalPer100g: 185,
    proteinPer100g: 24.0,
    carbsPer100g: 0.0,
    fatPer100g: 9.2,
    category: 'Viandes & Poissons',
  ),
  FoodsTableCompanion.insert(
    name: 'Sardines en conserve à l’huile',
    kcalPer100g: 208,
    proteinPer100g: 24.6,
    carbsPer100g: 0.0,
    fatPer100g: 11.5,
    category: 'Viandes & Poissons',
  ),
  FoodsTableCompanion.insert(
    name: 'Œuf entier cuit',
    kcalPer100g: 155,
    proteinPer100g: 13.0,
    carbsPer100g: 1.1,
    fatPer100g: 11.0,
    category: 'Viandes & Poissons',
  ),
  FoodsTableCompanion.insert(
    name: 'Haricots rouges cuits',
    kcalPer100g: 127,
    proteinPer100g: 8.7,
    carbsPer100g: 22.8,
    fatPer100g: 0.5,
    category: 'Légumineuses',
  ),

  // =====================================================
  // HUILES ET MATIÈRES GRASSES
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Huile de palme',
    kcalPer100g: 884,
    proteinPer100g: 0.0,
    carbsPer100g: 0.0,
    fatPer100g: 100.0,
    category: 'Matières grasses',
  ),
  FoodsTableCompanion.insert(
    name: 'Huile d’arachide',
    kcalPer100g: 884,
    proteinPer100g: 0.0,
    carbsPer100g: 0.0,
    fatPer100g: 100.0,
    category: 'Matières grasses',
  ),

  // =====================================================
  // LÉGUMES
  // =====================================================

  FoodsTableCompanion.insert(
    name: 'Salade verte',
    kcalPer100g: 15,
    proteinPer100g: 1.4,
    carbsPer100g: 2.9,
    fatPer100g: 0.2,
    category: 'Légumes',
  ),
  FoodsTableCompanion.insert(
    name: 'Légumes vapeur (mélange)',
    kcalPer100g: 35,
    proteinPer100g: 2.0,
    carbsPer100g: 6.5,
    fatPer100g: 0.3,
    category: 'Légumes',
  ),
];
