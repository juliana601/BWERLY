import 'package:flutter/material.dart';

import '../catalog/catalog_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) => const CatalogScreen(searchMode: true);
}
