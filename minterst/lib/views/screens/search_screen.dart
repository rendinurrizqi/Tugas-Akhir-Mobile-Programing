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

//import 'package:flutter/material.dart';
//import '../../viewmodels/pin_viewmodel.dart';
//
//class SearchScreen extends StatefulWidget {
//  const SearchScreen({Key? key}) : super(key: key);
//
//  @override
//  State<SearchScreen> createState() => _SearchScreenState();
//}
//
//class _SearchScreenState extends State<SearchScreen> {
//  final TextEditingController _searchController = TextEditingController();
//  final PinViewModel _viewModel = PinViewModel();
//
//  @override
//  void dispose() {
//    _searchController.dispose();
//    super.dispose();
//  }
//
//  @override
//  Widget build(BuildContext context) {
//    return Scaffold(
//      appBar: AppBar(
//        backgroundColor: Colors.white,
//        elevation: 0.5,
//        title: Container(
//          height: 40,
//          decoration: BoxDecoration(
//            color: Colors.grey[200],
//            borderRadius: BorderRadius.circular(24),
//          ),
//          child: TextField(
//            controller: _searchController,
//            decoration: InputDecoration(
//              hintText: 'Search...',
//              border: InputBorder.none,
//              prefixIcon: const Icon(Icons.search, size: 20),
//              suffixIcon: _searchController.text.isNotEmpty
//                  ? IconButton(
//                      icon: const Icon(Icons.clear, size: 20),
//                      onPressed: () {
//                        _searchController.clear();
//                        _viewModel.refreshPins();
//                        setState(() {});
//                      },
//                    )
//                  : null,
//              contentPadding: const EdgeInsets.symmetric(vertical: 10),
//            ),
//            onSubmitted: (value) {
//              if (value.isNotEmpty) {
//                _viewModel.searchPins(value);
//              }
//            },
//          ),
//        ),
//        actions: [
//          IconButton(
//            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
//            onPressed: () {},
//          ),
//        ],
//      ),
//      body: const Center(
//        child: Text('Hasil pencarian'),
//      ),
//    );
//  }
//}
