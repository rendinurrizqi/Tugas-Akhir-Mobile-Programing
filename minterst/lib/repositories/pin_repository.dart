import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pin_model.dart';

class PinRepository {
  // Gunakan data dummy karena Unsplash API memerlukan key
  Future<List<PinModel>> fetchPins({int page = 1, int perPage = 20}) async {
    // Simulasi delay API
    await Future.delayed(const Duration(seconds: 1));
    
    // Return dummy data
    return _getDummyData(perPage);
  }

  Future<List<PinModel>> searchPins(String query, {int page = 1}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getDummyData(10);
  }

  List<PinModel> _getDummyData(int count) {
    return List.generate(count, (index) {
      final random = DateTime.now().millisecondsSinceEpoch + index;
      return PinModel(
        id: 'pin_$index',
        imageUrl: 'https://picsum.photos/400/${500 + (index % 5) * 50}?random=$random',
        title: _getTitles()[index % _getTitles().length],
        author: _getAuthors()[index % _getAuthors().length],
        authorImage: 'https://i.pravatar.cc/150?img=${index % 70}',
        likes: (index + 1) * 15 + (index % 10) * 5,
      );
    });
  }

  List<String> _getTitles() {
    return [
      'Beautiful Landscape',
      'Modern Architecture',
      'Food Photography',
      'Nature Beauty',
      'City Life',
      'Abstract Art',
      'Travel Inspiration',
      'Fashion Style',
      'Interior Design',
      'Street Photography',
      'Minimalist Art',
      'Sunset View',
      'Ocean Waves',
      'Mountain Peak',
      'Urban Jungle',
    ];
  }

  List<String> _getAuthors() {
    return [
      'John Doe',
      'Jane Smith',
      'Mike Johnson',
      'Sarah Wilson',
      'Tom Brown',
      'Emma Davis',
      'Chris Lee',
      'Lisa Anderson',
      'David Chen',
      'Maria Garcia',
    ];
  }
}