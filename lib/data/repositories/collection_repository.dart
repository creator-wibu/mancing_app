import '../datasources/local_data_source.dart';
import '../../features/collection/models/collection_model.dart';

abstract class CollectionRepository {
  Future<List<CollectionItem>> getCollections();
  Future<CollectionItem?> getCollectionById(String id);
  Future<List<CollectionItem>> searchCollections(String query);
  Future<List<CollectionItem>> getCollectionsByCategory(String category);
}

class CollectionRepositoryImpl implements CollectionRepository {
  final LocalDataSourceImpl localDataSource;

  CollectionRepositoryImpl({required this.localDataSource});

  @override
  Future<List<CollectionItem>> getCollections() async {
    // For now, return sample data
    // In production, this would fetch from local database or API
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate loading
    return CollectionItem.sampleData;
  }

  @override
  Future<CollectionItem?> getCollectionById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300)); // Simulate loading
    try {
      return CollectionItem.sampleData.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<CollectionItem>> searchCollections(String query) async {
    await Future.delayed(const Duration(milliseconds: 400)); // Simulate loading
    if (query.isEmpty) {
      return CollectionItem.sampleData;
    }

    final lowercaseQuery = query.toLowerCase();
    return CollectionItem.sampleData.where((collection) {
      return collection.title.toLowerCase().contains(lowercaseQuery) ||
          collection.description.toLowerCase().contains(lowercaseQuery) ||
          collection.description.toLowerCase().contains(lowercaseQuery) ||
          collection.categories.any(
              (category) => category.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  @override
  Future<List<CollectionItem>> getCollectionsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 400)); // Simulate loading
    return CollectionItem.sampleData.where((collection) {
      return collection.categories
          .any((cat) => cat.toLowerCase() == category.toLowerCase());
    }).toList();
  }
}
