//@override
//Widget build(BuildContext context) {
//  return Scaffold(
//    appBar: AppBar(
//      backgroundColor: Colors.white,
//      elevation: 0.5,
//      title: Container(
//        height: 40,
//        decoration: BoxDecoration(
//          color: Colors.grey[200],
//          borderRadius: BorderRadius.circular(24),
//        ),
//        child: TextField(
//          controller: _searchController,
//          decoration: InputDecoration(
//            hintText: 'Search...',
//            border: InputBorder.none,
//            prefixIcon: const Icon(Icons.search, size: 20),
//            suffixIcon: _searchController.text.isNotEmpty
//                ? IconButton(
//                    icon: const Icon(Icons.clear, size: 20),
//                    onPressed: () {
//                      _searchController.clear();
//                      _viewModel.refreshPins();
//                    },
//                  )
//                : null,
//            contentPadding: const EdgeInsets.symmetric(vertical: 10),
//          ),
//          onSubmitted: (value) {
//            if (value.isNotEmpty) {
//              _viewModel.searchPins(value);
//            }
//          },
//        ),
//      ),
//      actions: [
//        IconButton(
//          icon: const Icon(Icons.notifications_outlined, color: Colors.black),
//          onPressed: () {},
//        ),
//      ],
//    ),
//  );
//}

import 'package:flutter/material.dart';
import '../../viewmodels/pin_viewmodel.dart';
import '../widgets/pin_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final PinViewModel _viewModel = PinViewModel();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isNotEmpty) {
      _viewModel.searchPins(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(24),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: false,
            decoration: InputDecoration(
              hintText: 'Search for ideas...',
              border: InputBorder.none,
              prefixIcon: const Icon(Icons.search, size: 20, color: Colors.grey),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 20),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
            onChanged: (value) {
              setState(() {});
            },
            onSubmitted: _performSearch,
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: _viewModel,
        builder: (context, child) {
          // Jika belum search, tampilkan kategori
          if (_viewModel.pins.isEmpty && !_viewModel.isLoading) {
            return _buildSearchIdeas();
          }

          // Jika loading
          if (_viewModel.isLoading && _viewModel.pins.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.red),
            );
          }

          // Jika ada error
          if (_viewModel.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(_viewModel.errorMessage),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _performSearch(_searchController.text),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Tampilkan hasil search
          return CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(8.0),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.7,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final pin = _viewModel.pins[index];
                      return PinCard(pin: pin);
                    },
                    childCount: _viewModel.pins.length,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearchIdeas() {
    final categories = [
      {'title': 'Fashion', 'icon': Icons.shopping_bag},
      {'title': 'Food', 'icon': Icons.restaurant},
      {'title': 'Travel', 'icon': Icons.flight},
      {'title': 'Art', 'icon': Icons.palette},
      {'title': 'Home Decor', 'icon': Icons.home},
      {'title': 'Photography', 'icon': Icons.camera_alt},
      {'title': 'Nature', 'icon': Icons.nature},
      {'title': 'Architecture', 'icon': Icons.apartment},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Explore ideas',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return InkWell(
                onTap: () {
                  _searchController.text = category['title'] as String;
                  _performSearch(category['title'] as String);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.primaries[index % Colors.primaries.length]
                        .withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        category['icon'] as IconData,
                        size: 40,
                        color: Colors.primaries[index % Colors.primaries.length],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category['title'] as String,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
