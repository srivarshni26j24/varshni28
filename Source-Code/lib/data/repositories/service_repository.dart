import '../models/government_service.dart';
import '../models/service_category.dart';
import '../seed/seed_services.dart';

/// Repository serving offline-ready government service procedures.
class ServiceRepository {
  List<ServiceCategory> getCategories() => SeedServices.categories;

  List<GovernmentService> getAllServices() => SeedServices.services;

  List<GovernmentService> getPopularServices() {
    return SeedServices.services.where((s) => s.isPopular).toList();
  }

  GovernmentService? getServiceById(String id) {
    for (final service in SeedServices.services) {
      if (service.id == id) return service;
    }
    return null;
  }

  ServiceCategory? getCategoryById(String id) {
    for (final category in SeedServices.categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  List<GovernmentService> searchServices({
    String query = '',
    String? categoryId,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return SeedServices.services.where((service) {
      final matchesCategory =
          categoryId == null || service.categoryId == categoryId;
      if (!matchesCategory) return false;
      if (normalizedQuery.isEmpty) return true;
      return service.title.toLowerCase().contains(normalizedQuery) ||
          service.shortSummary.toLowerCase().contains(normalizedQuery) ||
          service.department.toLowerCase().contains(normalizedQuery);
    }).toList();
  }
}
