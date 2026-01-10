import 'package:flutter/material.dart';
import '../../viewmodels/pin_viewmodel.dart';
import '../widgets/pin_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PinViewModel _viewModel = PinViewModel();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (_viewModel.hasMoreData && !_viewModel.isLoading) {
        _viewModel.loadPins();
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
        'minterst',
        style: TextStyle(
          color: Colors.redAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: AnimatedBuilder(
        animation: _viewModel,
        builder: (context, child) {
          if (_viewModel.isLoading && _viewModel.pins.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.red),
            );
          }

          if (_viewModel.hasError && _viewModel.pins.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(_viewModel.errorMessage),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _viewModel.refreshPins(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => _viewModel.refreshPins(),
            color: Colors.red,
            child: CustomScrollView(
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
                if (_viewModel.isLoading)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.red),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
  //    bottomNavigationBar: BottomNavigationBar(
  //      type: BottomNavigationBarType.fixed,
  //      selectedItemColor: Colors.black,
  //      unselectedItemColor: Colors.grey,
  //      currentIndex: 0,
  //      items: const [
  //        BottomNavigationBarItem(
  //          icon: Icon(Icons.home),
  //          label: 'Home',
  //        ),
  //        BottomNavigationBarItem(
  //          icon: Icon(Icons.search),
  //          label: 'Search',
  //        ),
  //        BottomNavigationBarItem(
  //          icon: Icon(Icons.add_box_outlined),
  //          label: 'Add',
  //        ),
  //        BottomNavigationBarItem(
  //          icon: Icon(Icons.person_outline),
  //          label: 'Profile',
  //        ),
  //      ],
  //    ),
    );
  }
}