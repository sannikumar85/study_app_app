import 'package:flutter/material.dart';

class PropertiesScreen extends StatefulWidget {
  const PropertiesScreen({super.key});

  @override
  State<PropertiesScreen> createState() => _PropertiesScreenState();
}

class _PropertiesScreenState extends State<PropertiesScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Residential', 'Commercial', 'Villa', 'Apartment'];

  final List<Map<String, dynamic>> _allProperties = [
    {
      'title': '4BHK Independent Villa',
      'price': '₹2.5 Cr',
      'location': 'Whitefield, Bangalore',
      'bedrooms': 4,
      'bathrooms': 4,
      'area': '3,200 sq ft',
      'image': 'assets/images/5bhk-independent-house.jpg',
      'type': 'Villa',
      'category': 'Residential',
      'isNew': true,
    },
    {
      'title': '3BHK Luxury Apartment',
      'price': '₹1.2 Cr',
      'location': 'Koramangala, Bangalore',
      'bedrooms': 3,
      'bathrooms': 2,
      'area': '1,850 sq ft',
      'image': 'assets/images/3bhk-luxury-flat.jpg',
      'type': 'Apartment',
      'category': 'Residential',
      'isNew': false,
    },
    {
      'title': 'Commercial Office Space',
      'price': '₹95 Lakh',
      'location': 'MG Road, Bangalore',
      'bedrooms': 0,
      'bathrooms': 2,
      'area': '2,100 sq ft',
      'image': 'assets/images/Office.jpg',
      'type': 'Office',
      'category': 'Commercial',
      'isNew': true,
    },
    {
      'title': '2BHK Modern Apartment',
      'price': '₹85 Lakh',
      'location': 'Electronic City, Bangalore',
      'bedrooms': 2,
      'bathrooms': 2,
      'area': '1,200 sq ft',
      'image': 'assets/images/2bhk-modern-flat.jpg',
      'type': 'Apartment',
      'category': 'Residential',
      'isNew': false,
    },
    {
      'title': '5BHK Luxury Villa',
      'price': '₹4.8 Cr',
      'location': 'HSR Layout, Bangalore',
      'bedrooms': 5,
      'bathrooms': 6,
      'area': '4,500 sq ft',
      'image': 'assets/images/4bhk-villa.jpg',
      'type': 'Villa',
      'category': 'Residential',
      'isNew': true,
    },
  ];

  List<Map<String, dynamic>> get _filteredProperties {
    if (_selectedFilter == 'All') {
      return _allProperties;
    }
    return _allProperties.where((property) => 
      property['category'] == _selectedFilter || property['type'] == _selectedFilter
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Properties',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.amber[700],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = filter == _selectedFilter;
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: Colors.amber[100],
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.amber[800] : Colors.grey[600],
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: isSelected ? Colors.amber[300]! : Colors.grey[300]!,
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Properties List
          Expanded(
            child: _filteredProperties.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredProperties.length,
                    itemBuilder: (context, index) {
                      return _buildPropertyCard(_filteredProperties[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to add property screen
        },
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
        label: const Text('Post Property'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildPropertyCard(Map<String, dynamic> property) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Property Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(property['image']),
                      fit: BoxFit.cover,
                      onError: (error, stackTrace) {},
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (property['isNew'])
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber[600],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'NEW',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.favorite_outline,
                    color: Colors.amber[600],
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          
          // Property Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        property['title'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        property['type'],
                        style: TextStyle(
                          color: Colors.amber[700],
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        property['location'],
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (property['bedrooms'] > 0) ...[
                      Icon(Icons.bed, color: Colors.grey[600], size: 16),
                      const SizedBox(width: 4),
                      Text(
                        '${property['bedrooms']} Bed',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                      const SizedBox(width: 16),
                    ],
                    Icon(Icons.bathroom, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${property['bathrooms']} Bath',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.square_foot, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 4),
                    Text(
                      property['area'],
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      property['price'],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber[700],
                      ),
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.amber[600]!),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          child: Text(
                            'View Details',
                            style: TextStyle(
                              color: Colors.amber[700],
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber[600],
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          child: const Text(
                            'Contact',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.amber[50],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off,
              size: 64,
              color: Colors.amber[300],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Properties Found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filter criteria',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _selectedFilter = 'All';
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber[600],
            ),
            child: const Text('Show All Properties'),
          ),
        ],
      ),
    );
  }
}