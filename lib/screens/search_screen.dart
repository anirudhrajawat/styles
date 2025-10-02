import 'package:flutter/material.dart';
import 'package:myapp/models/cloth_material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<ClothMaterial> _allMaterials = [
    const ClothMaterial(
      id: '1',
      name: 'Cotton Fabric',
      description: 'High-quality cotton fabric, new.',
      imageUrl: 'asset/cotton fiber.jpg',
      isWaste: false,
    ),
    const ClothMaterial(
      id: '2',
      name: 'Denim Scraps',
      description: 'Waste denim pieces, various sizes.',
      imageUrl: 'asset/dineam scraps.webp',
      isWaste: true,
    ),
    const ClothMaterial(
      id: '3',
      name: 'Silk Blend',
      description: 'New silk blend material, soft and luxurious.',
      imageUrl: 'asset/silk blend.jpg',
      isWaste: false,
    ),
    const ClothMaterial(
      id: '4',
      name: 'Wool Yarn Waste',
      description: 'Assorted wool yarn waste, ideal for crafts.',
      imageUrl: 'asset/wool yarn waste.webp',
      isWaste: true,
    ),
  ];

  List<ClothMaterial> _searchResults = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchResults = _allMaterials.where((material) => material.isWaste).toList();
  }

  void _performSearch(String query) {
    setState(() {
      _searchResults = _allMaterials
          .where((material) =>
              material.isWaste &&
              material.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('asset/figma.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Search Waste Materials'),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search waste materials',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _performSearch('');
                  },
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: _performSearch,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final material = _searchResults[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(material.imageUrl, height: 150, width: double.infinity, fit: BoxFit.cover),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            material.name,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(material.description),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Chip(
                            label: Text(material.isWaste ? 'Waste' : 'New'),
                            backgroundColor: material.isWaste ? Colors.red.shade100 : Colors.green.shade100,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        ),
      ),
    );
  }
}
