import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../core/constants/app_constants.dart';
import '../core/services/local_storage_service.dart';
import '../data/models/application_record.dart';
import '../data/models/government_service.dart';
import '../data/models/service_category.dart';
import '../data/repositories/service_repository.dart';

/// Manages catalog browsing, bookmarks, recently viewed guides, and tracked
/// application checklists.
class ServicesProvider extends ChangeNotifier {
  ServicesProvider({
    required this._repository,
    required this._storage,
  }) {
    _loadPersistedState();
  }

  final ServiceRepository _repository;
  final LocalStorageService _storage;
  final Uuid _uuid = const Uuid();

  static const int _maxRecentlyViewed = 5;

  String _searchQuery = '';
  String? _selectedCategoryId;
  Set<String> _bookmarkedIds = <String>{};
  List<String> _recentlyViewedIds = <String>[];
  List<ApplicationRecord> _records = <ApplicationRecord>[];

  String get searchQuery => _searchQuery;
  String? get selectedCategoryId => _selectedCategoryId;
  Set<String> get bookmarkedIds => Set.unmodifiable(_bookmarkedIds);
  List<String> get recentlyViewedIds => List.unmodifiable(_recentlyViewedIds);
  List<ApplicationRecord> get records => List.unmodifiable(_records);

  List<ServiceCategory> get categories => _repository.getCategories();
  List<GovernmentService> get allServices => _repository.getAllServices();
  List<GovernmentService> get popularServices => _repository.getPopularServices();

  List<GovernmentService> get filteredServices => _repository.searchServices(
        query: _searchQuery,
        categoryId: _selectedCategoryId,
      );

  List<GovernmentService> get bookmarkedServices => _bookmarkedIds
      .map(_repository.getServiceById)
      .whereType<GovernmentService>()
      .toList();

  List<GovernmentService> get recentlyViewedServices => _recentlyViewedIds
      .map(_repository.getServiceById)
      .whereType<GovernmentService>()
      .toList();

  int getServiceCountForCategory(String categoryId) {
    return _repository
        .getAllServices()
        .where((service) => service.categoryId == categoryId)
        .length;
  }

  GovernmentService? getServiceById(String id) => _repository.getServiceById(id);
  ServiceCategory? getCategoryById(String id) => _repository.getCategoryById(id);

  ApplicationRecord? getRecordById(String id) {
    for (final record in _records) {
      if (record.id == id) return record;
    }
    return null;
  }

  ApplicationRecord? getRecordForService(String serviceId) {
    for (final record in _records) {
      if (record.serviceId == serviceId) return record;
    }
    return null;
  }

  bool isBookmarked(String serviceId) => _bookmarkedIds.contains(serviceId);

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void selectCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategoryId = null;
    notifyListeners();
  }

  Future<void> recordServiceView(String serviceId) async {
    if (_repository.getServiceById(serviceId) == null) return;
    final updated = List<String>.from(_recentlyViewedIds)
      ..remove(serviceId)
      ..insert(0, serviceId);
    if (updated.length > _maxRecentlyViewed) {
      updated.removeRange(_maxRecentlyViewed, updated.length);
    }
    if (listEquals(updated, _recentlyViewedIds)) return;
    _recentlyViewedIds = updated;
    await _storage.setStringList(
      AppConstants.keyRecentlyViewedServices,
      _recentlyViewedIds,
    );
    notifyListeners();
  }

  Future<void> clearRecentlyViewed() async {
    _recentlyViewedIds = <String>[];
    await _storage.setStringList(
      AppConstants.keyRecentlyViewedServices,
      const <String>[],
    );
    notifyListeners();
  }

  Future<void> toggleBookmark(String serviceId) async {
    final updated = Set<String>.from(_bookmarkedIds);
    if (updated.contains(serviceId)) {
      updated.remove(serviceId);
    } else {
      updated.add(serviceId);
    }
    _bookmarkedIds = updated;
    await _storage.setStringList(
      AppConstants.keyBookmarkedServices,
      _bookmarkedIds.toList(),
    );
    notifyListeners();
  }

  Future<ApplicationRecord> startOrGetApplication(String serviceId) async {
    final existing = getRecordForService(serviceId);
    if (existing != null) return existing;

    final record = ApplicationRecord(
      id: _uuid.v4(),
      serviceId: serviceId,
      startedAt: DateTime.now(),
      checkedDocumentIds: const [],
      completedStepOrders: const [],
      status: ApplicationStatus.preparing,
    );
    _records = [record, ..._records];
    await _persistRecords();
    notifyListeners();
    return record;
  }

  Future<void> toggleDocumentChecked(String recordId, String documentId) async {
    final index = _records.indexWhere((r) => r.id == recordId);
    if (index == -1) return;

    final record = _records[index];
    final docs = List<String>.from(record.checkedDocumentIds);
    if (docs.contains(documentId)) {
      docs.remove(documentId);
    } else {
      docs.add(documentId);
    }
    _records[index] =
        _recalculateRecord(record.copyWith(checkedDocumentIds: docs));
    await _persistRecords();
    notifyListeners();
  }

  Future<void> toggleStepCompleted(String recordId, int stepOrder) async {
    final index = _records.indexWhere((r) => r.id == recordId);
    if (index == -1) return;

    final record = _records[index];
    final steps = List<int>.from(record.completedStepOrders);
    if (steps.contains(stepOrder)) {
      steps.remove(stepOrder);
    } else {
      steps.add(stepOrder);
    }
    _records[index] =
        _recalculateRecord(record.copyWith(completedStepOrders: steps));
    await _persistRecords();
    notifyListeners();
  }

  Future<void> updateApplicationStatus(
    String recordId,
    ApplicationStatus status,
  ) async {
    final index = _records.indexWhere((r) => r.id == recordId);
    if (index == -1) return;

    _records[index] = _records[index].copyWith(status: status);
    await _persistRecords();
    notifyListeners();
  }

  Future<void> updateApplicationNotes(String recordId, String notes) async {
    final index = _records.indexWhere((r) => r.id == recordId);
    if (index == -1) return;

    _records[index] = _records[index].copyWith(notes: notes);
    await _persistRecords();
    notifyListeners();
  }

  Future<void> removeApplication(String recordId) async {
    _records = _records.where((r) => r.id != recordId).toList();
    await _persistRecords();
    notifyListeners();
  }

  ApplicationRecord _recalculateRecord(ApplicationRecord record) {
    final service = _repository.getServiceById(record.serviceId);
    if (service == null) return record;
    final progress = record.calculateProgress(
      totalDocuments: service.requiredDocuments.length,
      totalSteps: service.steps.length,
    );
    if (progress >= 1.0 && record.status == ApplicationStatus.preparing) {
      return record.copyWith(status: ApplicationStatus.completed);
    }
    return record;
  }

  void _loadPersistedState() {
    _bookmarkedIds =
        _storage.getStringList(AppConstants.keyBookmarkedServices).toSet();
    _recentlyViewedIds =
        _storage.getStringList(AppConstants.keyRecentlyViewedServices);
    final rawRecords = _storage.getString(AppConstants.keyApplicationRecords);
    if (rawRecords == null || rawRecords.isEmpty) return;

    try {
      final decoded = jsonDecode(rawRecords) as List<dynamic>;
      _records = decoded
          .whereType<Map<String, dynamic>>()
          .map(ApplicationRecord.fromJson)
          .toList();
    } catch (_) {
      _records = <ApplicationRecord>[];
    }
  }

  Future<void> _persistRecords() async {
    final encoded = jsonEncode(_records.map((r) => r.toJson()).toList());
    await _storage.setString(AppConstants.keyApplicationRecords, encoded);
  }
}
