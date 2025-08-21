import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;

// Example data model for LPG price per location
class LpgLocation {
  final String id;
  final String category; // e.g., 'Apartment', 'House'
  final String name;
  final double lat;
  final double lng;
  final int price;
  final String region;
  final String supplier;
  final bool isFavorite;
  final String? userId;

  LpgLocation({
    required this.id,
    required this.category,
    required this.name,
    required this.lat,
    required this.lng,
    required this.price,
    required this.region,
    required this.supplier,
    required this.isFavorite,
    required this.userId,
  });
}

// Holds latest bill-derived unit price per user for map display
class _LatestBillInfo {
  final double unitPricePerM3;
  final String? billingMonth;
  final String? lpgProvider;

  _LatestBillInfo({
    required this.unitPricePerM3,
    this.billingMonth,
    this.lpgProvider,
  });
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  NaverMapController? _mapController;
  // Keep current zoom to drive clustering behavior
  double _currentZoom = 14;
  // Latest bill per userId to override displayed price
  Map<String, _LatestBillInfo> _latestBillByUserId = {};
  String _selectedCategory = 'All';
  String _selectedRegion = 'All';
  String _selectedSupplier = 'All';
  bool _showFavoritesOnly = false;
  bool _showMyHome = false;
  String? _userId; // Set this to the current user's ID for 'my home' highlight

  // For marker interactivity
  LpgLocation? _selectedLocation;
  List<LpgLocation> _currentMarkers = [];

  // Example filter lists (should be built from Firestore data in a real app)
  final List<String> _categories = ['All', 'Apartment', 'House'];
  final List<String> _regions = ['All', 'Seoul', 'Busan'];
  final List<String> _suppliers = ['All', 'LPG Co', 'Gas World'];

  @override
  Widget build(BuildContext context) {
    // Show a message if running on web
    if (kIsWeb) {
      return Scaffold(
        appBar: AppBar(title: const Text('LPG Map')),
        body: const Center(
          child: Text(
            'Naver Map is not supported on web.\nPlease use Android or iOS.',
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    // Show a message if not Android or iOS (desktop platforms)
    final isMobile = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);
    if (!isMobile) {
      return Scaffold(
        appBar: AppBar(title: const Text('LPG Map')),
        body: const Center(
          child: Text(
            'Naver Map is only supported on Android and iOS.',
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('LPG Map'),
        centerTitle: true,
      ),
      body: AnimatedGradientBackground(
        child: Stack(
          children: [
            // Listen to Firestore for real-time LPG locations and latest bills
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('locations').snapshots(),
              builder: (context, locSnapshot) {
                if (!locSnapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final locations = locSnapshot.data!.docs.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  return LpgLocation(
                    id: doc.id,
                    category: data['category'] ?? '',
                    name: data['name'] ?? '',
                    lat: (data['lat'] ?? 0).toDouble(),
                    lng: (data['lng'] ?? 0).toDouble(),
                    price: data['price'] ?? 0,
                    region: data['region'] ?? '',
                    supplier: data['supplier'] ?? '',
                    isFavorite: data['isFavorite'] ?? false,
                    userId: data['userId'],
                  );
                }).toList();

                return StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance.collection('bills').snapshots(),
                  builder: (context, billsSnapshot) {
                    if (billsSnapshot.hasData) {
                      final Map<String, _LatestBillInfo> byUser = {};
                      for (final doc in billsSnapshot.data!.docs) {
                        final data = doc.data() as Map<String, dynamic>;
                        final String? userId = data['userId'];
                        if (userId == null) continue;
                        final num? totalUsageNum = data['totalUsage'];
                        final num? billAmountNum = data['billAmount'];
                        if (totalUsageNum == null || billAmountNum == null) continue;
                        final double totalUsage = totalUsageNum.toDouble();
                        if (totalUsage == 0) continue;
                        final double unitPrice = billAmountNum.toDouble() / totalUsage;
                        // Always take the latest observed (can be improved by uploadedAt comparison)
                        byUser[userId] = _LatestBillInfo(
                          unitPricePerM3: unitPrice,
                          billingMonth: data['billingMonth']?.toString(),
                          lpgProvider: data['lpgProvider']?.toString(),
                        );
                      }
                      _latestBillByUserId = byUser;
                    }

                    // Apply filters
                    final filtered = locations.where((loc) {
                      if (_selectedCategory != 'All' && loc.category != _selectedCategory) return false;
                      if (_selectedRegion != 'All' && loc.region != _selectedRegion) return false;
                      if (_selectedSupplier != 'All' && loc.supplier != _selectedSupplier) return false;
                      if (_showFavoritesOnly && !loc.isFavorite) return false;
                      if (_showMyHome && loc.userId != _userId) return false;
                      return true;
                    }).toList();

                    _currentMarkers = filtered;
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _renderMarkersBasedOnZoom(filtered);
                    });
                    return const SizedBox.shrink();
                  },
                );
              },
            ),
            NaverMap(
              // Configure initial camera and UI controls
              options: const NaverMapViewOptions(
                initialCameraPosition: NCameraPosition(
                  target: NLatLng(37.5665, 126.9780),
                  zoom: 14,
                ),
                indoorEnable: true,
                locationButtonEnable: true,
                consumeSymbolTapEvents: false,
              ),
              onMapReady: (controller) async {
                // Save controller and render initial markers according to zoom
                _mapController = controller;
                final camera = await _mapController!.getCameraPosition();
                setState(() {
                  _currentZoom = camera.zoom;
                });
              },
              // Listen camera movement to re-cluster markers by zoom level
              // Signature: (NCameraUpdateReason reason, bool animated)
              onCameraChange: (reason, isAnimated) async {
                if (_mapController == null) return;
                // Query current camera to derive zoom level
                final camera = await _mapController!.getCameraPosition();
                final newZoom = camera.zoom;
                if ((newZoom - _currentZoom).abs() >= 0.1) {
                  _currentZoom = newZoom;
                  _renderMarkersBasedOnZoom(_currentMarkers);
                }
              },
              onCameraIdle: () async {
                // Ensure zoom is in sync when movement has stopped
                if (_mapController == null) return;
                final camera = await _mapController!.getCameraPosition();
                if ((camera.zoom - _currentZoom).abs() >= 0.01) {
                  setState(() {
                    _currentZoom = camera.zoom;
                  });
                  _renderMarkersBasedOnZoom(_currentMarkers);
                }
              },
            ),
            _buildFilterChips(),
          ],
        ),
      ),
    );
  }

  // Render markers or clusters according to current zoom level
  // Zoom tiers (heuristic):
  //  - zoom < 10: Area-level clusters (by region)
  //  - 10 <= zoom < 14: Complex-level clusters (by apartment complex name)
  //  - zoom >= 14: Individual apartments
  void _renderMarkersBasedOnZoom(List<LpgLocation> locations) async {
    if (_mapController == null) return;

    // Defensive copy to avoid mutations during async work
    final input = List<LpgLocation>.from(locations);
    final markers = <NMarker>{};

    if (_currentZoom < 10) {
      // Area-level clustering by region
      final regionGroups = _groupBy<LpgLocation, String>(input, (l) => l.region);
      for (final entry in regionGroups.entries) {
        final group = entry.value;
        if (group.isEmpty) continue;
        final center = _computeCenter(group);
        final minPrice = group.map((e) => _priceForLocation(e)).reduce((a, b) => a < b ? a : b);
        final marker = NMarker(
          id: 'cluster_region_${entry.key}',
          position: NLatLng(center.$1, center.$2),
          caption: NOverlayCaption(
            text: '${entry.key}\n${group.length} places\nmin ₩$minPrice',
          ),
        );
        // Zoom in when tapping a region cluster to reveal complexes
        marker.setOnTapListener((overlay) async {
          // Zoom in one step to reveal deeper clusters
          _mapController!.updateCamera(NCameraUpdate.zoomIn());
        });
        markers.add(marker);
      }
    } else if (_currentZoom < 14) {
      // Complex-level clustering by apartment complex name
      final complexGroups = _groupBy<LpgLocation, String>(input, (l) => l.name);
      for (final entry in complexGroups.entries) {
        final group = entry.value;
        if (group.isEmpty) continue;
        final center = _computeCenter(group);
        final minPrice = group.map((e) => _priceForLocation(e)).reduce((a, b) => a < b ? a : b);
        final marker = NMarker(
          id: 'cluster_complex_${entry.key}',
          position: NLatLng(center.$1, center.$2),
          caption: NOverlayCaption(
            text: '${entry.key}\n${group.length} apts\nmin ₩$minPrice',
          ),
        );
        // Zoom in when tapping a complex cluster to reveal individual apartments
        marker.setOnTapListener((overlay) async {
          // Zoom in one step to reveal individual apartments
          _mapController!.updateCamera(NCameraUpdate.zoomIn());
        });
        markers.add(marker);
      }
    } else {
      // Individual apartment markers with price
      for (final loc in input) {
        String? iconAsset;
        if (loc.category == 'Apartment') {
          iconAsset = 'assets/icons/apartment_marker.png';
        } else if (loc.category == 'House') {
          iconAsset = 'assets/icons/house_marker.png';
        }

        NOverlayImage? overlayImage;
        if (iconAsset != null) {
          try {
            overlayImage = await NOverlayImage.fromAssetImage(iconAsset);
          } catch (_) {
            overlayImage = null; // Fallback to default marker if asset missing
          }
        }

        final price = _priceForLocation(loc);
        final marker = NMarker(
          id: loc.id,
          position: NLatLng(loc.lat, loc.lng),
          caption: NOverlayCaption(text: '₩${price.toStringAsFixed(0)}/m³\n${loc.name}'),
          icon: overlayImage,
        );
        // Show details for the selected apartment
        marker.setOnTapListener((overlay) {
          _showLocationBottomSheet(loc);
        });
        markers.add(marker);
      }
    }

    _mapController!.clearOverlays();
    _mapController!.addOverlayAll(markers);
  }

  // Compute display price for a location, preferring the user's latest bill
  double _priceForLocation(LpgLocation loc) {
    if (loc.userId != null) {
      final bill = _latestBillByUserId[loc.userId!];
      if (bill != null && bill.unitPricePerM3.isFinite && bill.unitPricePerM3 > 0) {
        return bill.unitPricePerM3;
      }
    }
    return loc.price.toDouble();
  }

  // Helper to group a list by a key extractor
  Map<K, List<T>> _groupBy<T, K>(List<T> items, K Function(T) keyOf) {
    final map = <K, List<T>>{};
    for (final item in items) {
      final key = keyOf(item);
      final list = map.putIfAbsent(key, () => <T>[]);
      list.add(item);
    }
    return map;
  }

  // Compute geographic center (average latitude/longitude) for a cluster
  (double, double) _computeCenter(List<LpgLocation> group) {
    double latSum = 0;
    double lngSum = 0;
    for (final l in group) {
      latSum += l.lat;
      lngSum += l.lng;
    }
    return (latSum / group.length, lngSum / group.length);
  }

  // Show a bottom sheet with location details and favorite toggle
  void _showLocationBottomSheet(LpgLocation location) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: GlassCard(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(location.name, style: Theme.of(context).textTheme.titleLarge),
                      ),
                      IconButton(
                        icon: Icon(
                          location.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: location.isFavorite ? Colors.red : Colors.grey,
                        ),
                        onPressed: () async {
                          // Toggle favorite in Firestore
                          await FirebaseFirestore.instance
                              .collection('locations')
                              .doc(location.id)
                              .update({'isFavorite': !location.isFavorite});
                          Navigator.pop(context); // Close sheet after toggle
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('₩${_priceForLocation(location).toStringAsFixed(0)}/m³', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text('Category: ${location.category}'),
                  Text('Region: ${location.region}'),
                  Text('Supplier: ${location.supplier}'),
                  if (location.userId == _userId)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: const [
                          Icon(Icons.home, color: Colors.blue),
                          SizedBox(width: 4),
                          Text('My Home', style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                    ),
                  // Show address and date if present (add these fields to LpgLocation if needed)
                  if (location is LpgLocation && (location as dynamic).address != null)
                    Text('Address: ${(location as dynamic).address}'),
                  if (location is LpgLocation && (location as dynamic).date != null)
                    Text('Date: ${(location as dynamic).date}'),
                  const SizedBox(height: 16),
                  // Directions button (optional)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.directions),
                      label: const Text('Directions'),
                      style: AppTheme.primaryButtonStyle,
                      onPressed: () {
                        // Open Naver Map or Google Maps with the location
                        // (You can implement url_launcher logic here)
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Build filter chips for category, region, supplier, favorites, my home
  Widget _buildFilterChips() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      left: 16,
      right: 16,
      child: GlassCard(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ..._buildChoiceChips('Category', _categories, _selectedCategory, (val) {
                setState(() => _selectedCategory = val);
              }),
              ..._buildChoiceChips('Region', _regions, _selectedRegion, (val) {
                setState(() => _selectedRegion = val);
              }),
              ..._buildChoiceChips('Supplier', _suppliers, _selectedSupplier, (val) {
                setState(() => _selectedSupplier = val);
              }),
              FilterChip(
                label: const Text('Favorites'),
                selected: _showFavoritesOnly,
                onSelected: (val) => setState(() => _showFavoritesOnly = val),
              ),
              FilterChip(
                label: const Text('My Home'),
                selected: _showMyHome,
                onSelected: (val) => setState(() => _showMyHome = val),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper to build choice chips for filters
  List<Widget> _buildChoiceChips(String label, List<String> options, String selected, ValueChanged<String> onSelected) {
    return options.map((opt) {
      final isSelected = selected == opt;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ChoiceChip(
          label: Text(opt),
          selected: isSelected,
          onSelected: (val) => onSelected(opt),
          selectedColor: AppTheme.primaryColor,
          backgroundColor: AppTheme.surfaceColor,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : AppTheme.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }).toList();
  }
} 