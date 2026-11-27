import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';

import 'add_business_screen.dart';

/// Data model for a Samaj Business listing
class SamajBusiness {
  final String id;
  final String name;
  final String owner;
  final String category;
  final String subCategory;
  final String type; // Retail, Service, Wholesale, Manufacturing
  final String description;
  final String address;
  final String city;
  final String state;
  final String country;
  final String phone;
  final String email;
  final String website;
  final String establishedYear;
  final IconData icon;

  const SamajBusiness({
    required this.id,
    required this.name,
    required this.owner,
    required this.category,
    required this.subCategory,
    required this.type,
    required this.description,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.phone,
    required this.email,
    required this.website,
    required this.establishedYear,
    required this.icon,
  });

  String get location => '$city, $state, $country';
  String get tag => '$category · $type';
}

class BusinessDirectoryScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const BusinessDirectoryScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<BusinessDirectoryScreen> createState() => _BusinessDirectoryScreenState();
}

class _BusinessDirectoryScreenState extends State<BusinessDirectoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Active filters
  String _selectedCategory = 'All';
  String _selectedCity = 'All';
  String _selectedState = 'All';
  String _selectedCountry = 'All';

  // Available categories
  final List<String> _categories = const ['All', 'Jewellery', 'IT Services', 'Agriculture', 'Logistics', 'Construction', 'Textiles', 'Healthcare', 'Automobile'];

  // Cascading Location Hierarchy: Country -> State -> List of Cities
  static const Map<String, Map<String, List<String>>> _locationHierarchy = {
    'India': {
      'Gujarat': ['Bhuj', 'Surat', 'Ahmedabad', 'Gandhidham', 'Mandvi', 'Anjar', 'Mundra'],
      'Maharashtra': ['Mumbai', 'Pune', 'Nashik', 'Nagpur'],
      'Karnataka': ['Bengaluru', 'Hubballi'],
    },
    'Kenya': {
      'Nairobi County': ['Nairobi', 'Westlands'],
      'Mombasa County': ['Mombasa'],
      'Kisumu County': ['Kisumu'],
    },
    'United Kingdom': {
      'Greater London': ['London', 'Harrow', 'Wembley'],
      'Leicestershire': ['Leicester'],
    },
    'United States': {
      'New Jersey': ['Edison', 'Jersey City'],
      'California': ['San Jose', 'Los Angeles'],
      'Texas': ['Houston', 'Dallas'],
    },
  };

  // Get available countries
  List<String> get _availableCountries => ['All', ..._locationHierarchy.keys];

  // Get available states dynamically based on selected country
  List<String> _getAvailableStatesFor(String country) {
    if (country == 'All') {
      final states = <String>{};
      for (final stateMap in _locationHierarchy.values) {
        states.addAll(stateMap.keys);
      }
      return ['All', ...states];
    }
    final states = _locationHierarchy[country]?.keys.toList() ?? [];
    return ['All', ...states];
  }

  // Get available cities dynamically based on selected country & state
  List<String> _getAvailableCitiesFor(String country, String state) {
    if (state != 'All') {
      for (final entry in _locationHierarchy.entries) {
        if (country == 'All' || entry.key == country) {
          if (entry.value.containsKey(state)) {
            return ['All', ...?entry.value[state]];
          }
        }
      }
    }

    if (country != 'All') {
      final cities = <String>{};
      final stateMap = _locationHierarchy[country];
      if (stateMap != null) {
        for (final cityList in stateMap.values) {
          cities.addAll(cityList);
        }
      }
      return ['All', ...cities];
    }

    // When both Country and State are 'All'
    final allCities = <String>{};
    for (final stateMap in _locationHierarchy.values) {
      for (final cityList in stateMap.values) {
        allCities.addAll(cityList);
      }
    }
    return ['All', ...allCities];
  }

  String? _findCountryForState(String state) {
    if (state == 'All') return null;
    for (final entry in _locationHierarchy.entries) {
      if (entry.value.containsKey(state)) {
        return entry.key;
      }
    }
    return null;
  }

  MapEntry<String, String>? _findLocationForCity(String city) {
    if (city == 'All') return null;
    for (final countryEntry in _locationHierarchy.entries) {
      for (final stateEntry in countryEntry.value.entries) {
        if (stateEntry.value.contains(city)) {
          return MapEntry(countryEntry.key, stateEntry.key);
        }
      }
    }
    return null;
  }

  // Cascading location selection handlers
  void _setCountry(String country) {
    setState(() {
      _selectedCountry = country;
      // If the currently selected state doesn't belong to this country, reset it
      final states = _getAvailableStatesFor(country);
      if (!states.contains(_selectedState)) {
        _selectedState = 'All';
      }
      // If the currently selected city doesn't belong to this country, reset it
      final cities = _getAvailableCitiesFor(country, _selectedState);
      if (!cities.contains(_selectedCity)) {
        _selectedCity = 'All';
      }
    });
  }

  void _setState(String state) {
    setState(() {
      _selectedState = state;
      if (state != 'All') {
        // Auto-select parent country if it was 'All'
        final parentCountry = _findCountryForState(state);
        if (parentCountry != null) {
          _selectedCountry = parentCountry;
        }
      }
      // If currently selected city doesn't belong to this state, reset it
      final cities = _getAvailableCitiesFor(_selectedCountry, state);
      if (!cities.contains(_selectedCity)) {
        _selectedCity = 'All';
      }
    });
  }

  void _setCity(String city) {
    setState(() {
      _selectedCity = city;
      if (city != 'All') {
        // Auto-select parent state and country
        final loc = _findLocationForCity(city);
        if (loc != null) {
          _selectedCountry = loc.key;
          _selectedState = loc.value;
        }
      }
    });
  }

  // Initial mock directory data
  static const List<SamajBusiness> _initialBusinesses = [
    SamajBusiness(
      id: '1',
      name: 'Shree Jewellers',
      owner: 'Rajesh Shah',
      category: 'Jewellery',
      subCategory: 'Gold & Diamond',
      type: 'Retail',
      description: 'Handcrafted gold and diamond jewellery for weddings and festivals since 1992.',
      address: 'Shop 12-14, Swaminarayan Complex, Ring Road',
      city: 'Surat',
      state: 'Gujarat',
      country: 'India',
      phone: '+91 98250 41290',
      email: 'contact@shreejewellers.in',
      website: 'www.shreejewellers.in',
      establishedYear: '1992',
      icon: Icons.diamond_outlined,
    ),
    SamajBusiness(
      id: '2',
      name: 'TechNova Solutions',
      owner: 'Meera Patel',
      category: 'IT Services',
      subCategory: 'Software & Cloud',
      type: 'Service',
      description: 'Web, mobile and cloud solutions for small and growing businesses.',
      address: '402, Platinum Tech Park, Viman Nagar',
      city: 'Pune',
      state: 'Maharashtra',
      country: 'India',
      phone: '+91 94280 88219',
      email: 'hello@technovasolutions.com',
      website: 'www.technovasolutions.com',
      establishedYear: '2016',
      icon: Icons.laptop_chromebook_rounded,
    ),
    SamajBusiness(
      id: '3',
      name: 'Patel Agro & Spices Exports',
      owner: 'Arvind Patel',
      category: 'Agriculture',
      subCategory: 'Cumin & Castor',
      type: 'Wholesale',
      description: 'Leading processors and exporters of premium Kutch cumin, mustard, and organic ground spices.',
      address: 'Plot 48, GIDC Industrial Estate, Madhapar',
      city: 'Bhuj',
      state: 'Gujarat',
      country: 'India',
      phone: '+91 98790 32155',
      email: 'export@patelagro.com',
      website: 'www.patelagrospices.com',
      establishedYear: '1984',
      icon: Icons.agriculture_rounded,
    ),
    SamajBusiness(
      id: '4',
      name: 'Kutch Global Logistics',
      owner: 'Bhavesh Pokar',
      category: 'Logistics',
      subCategory: 'Container & Fleet',
      type: 'Service',
      description: 'Full-fleet container transport, customs clearing, and cold chain logistics directly from Mundra port.',
      address: 'Office 208, Port View Commercial Hub',
      city: 'Gandhidham',
      state: 'Gujarat',
      country: 'India',
      phone: '+91 99251 77340',
      email: 'ops@kutchgloballogistics.com',
      website: 'www.kutchgloballogistics.com',
      establishedYear: '2005',
      icon: Icons.local_shipping_outlined,
    ),
    SamajBusiness(
      id: '5',
      name: 'Swastik Infra & Construction',
      owner: 'Hitesh Limbani',
      category: 'Construction',
      subCategory: 'Residential & Commercial',
      type: 'Service',
      description: 'Modern residential apartments, commercial shopping centers, and eco-friendly construction services.',
      address: '7th Floor, Swastik House, SG Highway',
      city: 'Ahmedabad',
      state: 'Gujarat',
      country: 'India',
      phone: '+91 98242 11993',
      email: 'info@swastikinfra.org',
      website: 'www.swastikinfraconstruction.com',
      establishedYear: '1998',
      icon: Icons.apartment_rounded,
    ),
    SamajBusiness(
      id: '6',
      name: 'Divine Bandhani & Textiles',
      owner: 'Nayna Patel',
      category: 'Textiles',
      subCategory: 'Ethnic Wear',
      type: 'Manufacturing',
      description: 'Authentic hand-dyed Kutchi Bandhani, Ajrakh sarees, dupattas, and traditional wedding apparel.',
      address: 'Main Bazaar, Near Tower Clock',
      city: 'Mandvi',
      state: 'Gujarat',
      country: 'India',
      phone: '+91 94088 66120',
      email: 'divinebandhani@gmail.com',
      website: 'www.divinebandhani.in',
      establishedYear: '2010',
      icon: Icons.checkroom_rounded,
    ),
    SamajBusiness(
      id: '7',
      name: 'Nairobi Kutch Hardware & Tools',
      owner: 'Ketan Halai',
      category: 'Construction',
      subCategory: 'Building Materials',
      type: 'Retail',
      description: 'Wholesale and retail distributor of power tools, plumbing fixtures, and industrial hardware.',
      address: 'Enterprise Road, Industrial Area',
      city: 'Nairobi',
      state: 'Nairobi County',
      country: 'Kenya',
      phone: '+254 722 554310',
      email: 'sales@kutchhardware.co.ke',
      website: 'www.kutchhardware.co.ke',
      establishedYear: '1978',
      icon: Icons.handyman_outlined,
    ),
    SamajBusiness(
      id: '8',
      name: 'Apex Dental & Implant Centre',
      owner: 'Dr. Jignesh Senghani',
      category: 'Healthcare',
      subCategory: 'Dental Clinic',
      type: 'Service',
      description: 'Advanced painless laser dentistry, cosmetic smile designing, and dental implant solutions.',
      address: '101, Medical Enclave, Borivali West',
      city: 'Mumbai',
      state: 'Maharashtra',
      country: 'India',
      phone: '+91 98190 44211',
      email: 'drjignesh@apexdental.in',
      website: 'www.apexdental.in',
      establishedYear: '2012',
      icon: Icons.medical_services_outlined,
    ),
  ];

  late List<SamajBusiness> _allBusinesses;

  @override
  void initState() {
    super.initState();
    _allBusinesses = List.from(_initialBusinesses);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Filtered list computed from search query and filter pills
  List<SamajBusiness> get _filteredBusinesses {
    return _allBusinesses.where((b) {
      // Search text match
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          b.name.toLowerCase().contains(query) ||
          b.owner.toLowerCase().contains(query) ||
          b.category.toLowerCase().contains(query) ||
          b.city.toLowerCase().contains(query) ||
          b.description.toLowerCase().contains(query);

      // Category filter
      final matchesCategory = _selectedCategory == 'All' || b.category == _selectedCategory;

      // City filter
      final matchesCity = _selectedCity == 'All' || b.city == _selectedCity;

      // State filter
      final matchesState = _selectedState == 'All' || b.state == _selectedState;

      // Country filter
      final matchesCountry = _selectedCountry == 'All' || b.country == _selectedCountry;

      return matchesSearch && matchesCategory && matchesCity && matchesState && matchesCountry;
    }).toList();
  }

  bool get _hasActiveFilters => _selectedCategory != 'All' || _selectedCity != 'All' || _selectedState != 'All' || _selectedCountry != 'All' || _searchQuery.isNotEmpty;

  void _resetAllFilters() {
    setState(() {
      _selectedCategory = 'All';
      _selectedCity = 'All';
      _selectedState = 'All';
      _selectedCountry = 'All';
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final businesses = _filteredBusinesses;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. MAROON APP BAR & SEARCH ====================
          _buildHeaderAndSearch(context),

          // ==================== 2. BUSINESS CARDS LIST ====================
          Expanded(
            child: businesses.isEmpty
                ? ListView(padding: const EdgeInsets.fromLTRB(18, 14, 18, 24), children: [_buildEmptyState(context)])
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                    itemCount: businesses.length,
                    itemBuilder: (context, index) {
                      final business = businesses[index];
                      return Padding(padding: const EdgeInsets.only(bottom: 16), child: _buildBusinessCard(context, business));
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ==================== 1. TOP HEADER & SEARCH ====================
  Widget _buildHeaderAndSearch(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Back button, Centered Screen Title, Gold Tune Filter button
            SizedBox(
              height: 42,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Centered Title
                  Center(
                    child: Text(
                      'Business Directory',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary),
                    ),
                  ),

                  // Back Button (shown only when showBackButton is true)
                  if (widget.showBackButton)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          if (widget.onBack != null) {
                            widget.onBack!();
                          } else if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: context.surface.withValues(alpha: 0.16), shape: BoxShape.circle),
                          child: Icon(Icons.arrow_back, color: context.onPrimary, size: 20),
                        ),
                      ),
                    ),

                  // Gold Filter Button (pinned right)
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => _openAdvancedFilterModal(context),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: context.tertiary, // Heritage Gold from logo
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 8, offset: const Offset(0, 2))],
                        ),
                        child: Icon(Icons.tune_rounded, color: context.textPrimary, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // White Search Bar
            Container(
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 3))],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                style: TextStyle(fontSize: 15, color: context.textPrimary, fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: 'Search business by name',
                  hintStyle: TextStyle(fontSize: 14.5, color: context.textHint),
                  prefixIcon: Icon(Icons.search_rounded, color: context.textSecondary, size: 22),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          color: context.textSecondary,
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 2. HORIZONTAL FILTER CHIPS ====================
  Widget _buildFilterChipsRow(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            // "All" Pill
            _buildSelectionChip(
              context,
              label: 'All',
              isSelected: _selectedCategory == 'All' && _selectedCity == 'All' && _selectedState == 'All' && _selectedCountry == 'All',
              onTap: _resetAllFilters,
            ),
            const SizedBox(width: 8),

            // "Category ⌵" Dropdown Chip
            _buildDropdownChip(context, label: _selectedCategory == 'All' ? 'Category' : _selectedCategory, isActive: _selectedCategory != 'All', onTap: () => _openCategoryFilterSheet(context)),
            const SizedBox(width: 8),

            // "Country ⌵" Dropdown Chip
            _buildDropdownChip(context, label: _selectedCountry == 'All' ? 'Country' : _selectedCountry, isActive: _selectedCountry != 'All', onTap: () => _openCountryFilterSheet(context)),
            const SizedBox(width: 8),

            // "State ⌵" Dropdown Chip
            _buildDropdownChip(context, label: _selectedState == 'All' ? 'State' : _selectedState, isActive: _selectedState != 'All', onTap: () => _openStateFilterSheet(context)),
            const SizedBox(width: 8),

            // "City ⌵" Dropdown Chip
            _buildDropdownChip(context, label: _selectedCity == 'All' ? 'City' : _selectedCity, isActive: _selectedCity != 'All', onTap: () => _openCityFilterSheet(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionChip(BuildContext context, {required String label, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.primary : context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? context.primary : context.border),
          boxShadow: [if (isSelected) BoxShadow(color: context.primary.withValues(alpha: 0.25), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: isSelected ? context.onPrimary : context.textPrimary),
        ),
      ),
    );
  }

  Widget _buildDropdownChip(BuildContext context, {required String label, required bool isActive, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? context.accentYellowBg : context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isActive ? context.accentYellow : context.border, width: isActive ? 1.5 : 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 13, fontWeight: isActive ? FontWeight.bold : FontWeight.w500, color: isActive ? context.textPrimary : context.textPrimary),
            ),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: isActive ? context.textPrimary : context.textSecondary),
          ],
        ),
      ),
    );
  }

  // ==================== 4. BUSINESS CARD ====================
  Widget _buildBusinessCard(BuildContext context, SamajBusiness business) {
    return GestureDetector(
      onTap: () => _showBusinessDetailsModal(context, business),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.border),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Square Icon + Title / Owner / Tag + Trailing Chevron
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Square Rounded Icon Container (Gold Tint + Maroon Icon)
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(16)),
                  child: Icon(business.icon, color: context.primary, size: 28),
                ),
                const SizedBox(width: 14),

                // Title, Owner & Tag Pill
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Business Name
                      Text(
                        business.name,
                        style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                      ),
                      const SizedBox(height: 3),

                      // Owner Name with Person icon
                      Row(
                        children: [
                          Icon(Icons.person, size: 14, color: context.textSecondary),
                          const SizedBox(width: 4),
                          Text(business.owner, style: TextStyle(fontSize: 13, color: context.textSecondary)),
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Tag Pill (e.g. "Jewellery · Retail")
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3.5),
                        decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(20)),
                        child: Text(
                          business.tag,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: context.accentYellow),
                        ),
                      ),
                    ],
                  ),
                ),

                // Trailing arrow indicator
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Icon(Icons.arrow_forward_ios_rounded, size: 15, color: context.textHint),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Business Description
            Text(
              business.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13.5, height: 1.45, color: context.textSecondary),
            ),

            const SizedBox(height: 10),

            // Location Row (Pin + Surat, Gujarat, India)
            Row(
              children: [
                Icon(Icons.location_on, size: 15, color: context.primary),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(business.location, style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==================== EMPTY STATE ====================
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: context.accentYellowBg, shape: BoxShape.circle),
              child: Icon(Icons.search_off_rounded, size: 48, color: context.accentYellow),
            ),
            const SizedBox(height: 18),
            Text(
              'No businesses found',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search terms or filters.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: context.textSecondary),
            ),
            const SizedBox(height: 18),
            TextButton.icon(
              onPressed: _resetAllFilters,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset All Filters'),
              style: TextButton.styleFrom(foregroundColor: context.primary),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== CALL ACTION HANDLER ====================
  void _handleCall(BuildContext context, SamajBusiness business) {
    AppLauncherService.makePhoneCall(context, business.phone, recipientName: '${business.name} (${business.owner})');
  }

  // ==================== ADD / REGISTER BUSINESS SCREEN ====================
  Future<void> _openAddBusinessScreen(BuildContext context) async {
    final newBiz = await Navigator.push<SamajBusiness>(context, MaterialPageRoute(builder: (_) => const AddBusinessScreen()));
    if (newBiz != null && mounted) {
      setState(() {
        _allBusinesses.insert(0, newBiz);
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('🎉 ${newBiz.name} registered and listed in directory!'), backgroundColor: context.success, behavior: SnackBarBehavior.floating));
    }
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Jewellery':
        return Icons.diamond_outlined;
      case 'IT Services':
        return Icons.computer_rounded;
      case 'Agriculture':
        return Icons.agriculture_rounded;
      case 'Logistics':
        return Icons.local_shipping_outlined;
      case 'Construction':
        return Icons.apartment_rounded;
      case 'Textiles':
        return Icons.checkroom_rounded;
      case 'Healthcare':
        return Icons.medical_services_outlined;
      case 'Automobile':
        return Icons.directions_car_filled_outlined;
      default:
        return Icons.storefront_rounded;
    }
  }

  Widget _buildFormFieldLabel(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, {required String hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: context.textHint, fontSize: 13),
      fillColor: context.inputBg,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: context.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: context.border),
      ),
    );
  }

  // ==================== VIEW DETAILS MODAL ====================
  void _showBusinessDetailsModal(BuildContext context, SamajBusiness business) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8,
          maxChildSize: 0.94,
          minChildSize: 0.5,
          builder: (_, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle bar
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Header Row with Icon & Title
                  Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(18)),
                        child: Icon(business.icon, color: context.primary, size: 32),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              business.name,
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                            ),
                            const SizedBox(height: 4),
                            Text('Prop. ${business.owner}', style: TextStyle(fontSize: 13.5, color: context.textSecondary)),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(20)),
                              child: Text(
                                business.tag,
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: context.accentYellow),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  Divider(color: context.border),
                  const SizedBox(height: 16),

                  // About Section
                  Text(
                    'About Business',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textPrimary),
                  ),
                  const SizedBox(height: 6),
                  Text(business.description, style: TextStyle(fontSize: 14, height: 1.5, color: context.textSecondary)),

                  const SizedBox(height: 20),

                  // Info Tiles
                  _buildDetailTile(context, icon: Icons.location_on_outlined, title: 'Address', value: '${business.address}\n${business.location}'),
                  _buildDetailTile(
                    context,
                    icon: Icons.phone_outlined,
                    title: 'Contact Phone',
                    value: business.phone,
                    onTap: () => AppLauncherService.makePhoneCall(context, business.phone, recipientName: business.name),
                  ),
                  _buildDetailTile(
                    context,
                    icon: Icons.email_outlined,
                    title: 'Email Address',
                    value: business.email,
                    onTap: () => AppLauncherService.sendEmail(context, business.email, subject: 'Inquiry regarding ${business.name} via SKLPS Directory'),
                  ),
                  _buildDetailTile(
                    context,
                    icon: Icons.language_rounded,
                    title: 'Official Website',
                    value: business.website,
                    onTap: () => AppLauncherService.openWebUrl(context, business.website, title: business.name),
                  ),
                  _buildDetailTile(context, icon: Icons.calendar_today_outlined, title: 'Established', value: 'Serving since ${business.establishedYear}'),

                  // const SizedBox(height: 24),

                  // // Action Buttons: Call & WhatsApp
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: ElevatedButton.icon(
                  //         onPressed: () {
                  //           Navigator.pop(ctx);
                  //           _handleCall(context, business);
                  //         },
                  //         icon: const Icon(Icons.call, size: 18),
                  //         label: const Text('Call Now'),
                  //         style: ElevatedButton.styleFrom(
                  //           backgroundColor: context.primary,
                  //           foregroundColor: context.onPrimary,
                  //           minimumSize: const Size.fromHeight(48),
                  //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  //         ),
                  //       ),
                  //     ),
                  //     const SizedBox(width: 12),
                  //     Expanded(
                  //       child: ElevatedButton.icon(
                  //         onPressed: () {
                  //           Navigator.pop(ctx);
                  //           AppLauncherService.openWhatsApp(context, business.phone, message: 'Hello ${business.owner}, inquiring about ${business.name} via SKLPS Samaj Directory.');
                  //         },
                  //         icon: const Icon(Icons.chat_bubble_outline, size: 18),
                  //         label: const Text('WhatsApp'),
                  //         style: ElevatedButton.styleFrom(
                  //           backgroundColor: context.brandWhatsApp,
                  //           foregroundColor: Colors.white,
                  //           minimumSize: const Size.fromHeight(48),
                  //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailTile(BuildContext context, {required IconData icon, required String title, required String value, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 14.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: context.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 12, color: context.textSecondary)),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: onTap != null ? context.primary : context.textPrimary),
                  ),
                ],
              ),
            ),
            if (onTap != null) Icon(Icons.arrow_forward_ios_rounded, size: 13, color: context.textSecondary),
          ],
        ),
      ),
    );
  }

  // ==================== FILTER SHEETS ====================
  void _openCategoryFilterSheet(BuildContext context) {
    _showSingleSelectionSheet(
      context,
      title: 'Filter by Category',
      options: _categories,
      selectedValue: _selectedCategory,
      onSelected: (val) {
        setState(() {
          _selectedCategory = val;
        });
      },
    );
  }

  void _openCountryFilterSheet(BuildContext context) {
    _showSingleSelectionSheet(context, title: 'Filter by Country', options: _availableCountries, selectedValue: _selectedCountry, onSelected: (val) => _setCountry(val));
  }

  void _openStateFilterSheet(BuildContext context) {
    _showSingleSelectionSheet(
      context,
      title: _selectedCountry == 'All' ? 'Filter by State' : 'Filter by State ($_selectedCountry)',
      options: _getAvailableStatesFor(_selectedCountry),
      selectedValue: _selectedState,
      onSelected: (val) => _setState(val),
    );
  }

  void _openCityFilterSheet(BuildContext context) {
    final title = _selectedState != 'All' ? 'Filter by City ($_selectedState)' : (_selectedCountry != 'All' ? 'Filter by City ($_selectedCountry)' : 'Filter by City');

    _showSingleSelectionSheet(context, title: title, options: _getAvailableCitiesFor(_selectedCountry, _selectedState), selectedValue: _selectedCity, onSelected: (val) => _setCity(val));
  }

  void _showSingleSelectionSheet(BuildContext context, {required String title, required List<String> options, required String selectedValue, required ValueChanged<String> onSelected}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (context, idx) {
                      final item = options[idx];
                      final isSelected = item == selectedValue;
                      return Material(
                        type: MaterialType.transparency,
                        child: ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            item,
                            style: TextStyle(fontSize: 15, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.primary : context.textPrimary),
                          ),
                          trailing: isSelected ? Icon(Icons.check_circle, color: context.primary) : null,
                          onTap: () {
                            onSelected(item);
                            Navigator.pop(ctx);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==================== ADVANCED FILTER MODAL (GOLD BUTTON) ====================
  void _openAdvancedFilterModal(BuildContext context) {
    String tempCategory = _selectedCategory;
    String tempCity = _selectedCity;
    String tempState = _selectedState;
    String tempCountry = _selectedCountry;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Filter Businesses',
                            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: context.textPrimary),
                          ),
                          TextButton(
                            onPressed: () {
                              setModalState(() {
                                tempCategory = 'All';
                                tempCity = 'All';
                                tempState = 'All';
                                tempCountry = 'All';
                              });
                            },
                            child: Text(
                              'Reset',
                              style: TextStyle(color: context.primary, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Category Selector Chips
                      Text(
                        'Category',
                        style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: context.textPrimary),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _categories.map((cat) {
                          final isSelected = tempCategory == cat;
                          return GestureDetector(
                            onTap: () {
                              setModalState(() {
                                tempCategory = cat;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: isSelected ? context.primary : context.card,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: isSelected ? context.primary : context.border),
                              ),
                              child: Text(
                                cat,
                                style: TextStyle(fontSize: 12.5, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.onPrimary : context.textPrimary),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),

                      // Country Dropdown (1st in Location Hierarchy)
                      _buildFilterDropdown(
                        context,
                        label: 'Country',
                        value: tempCountry,
                        items: _availableCountries,
                        onChanged: (val) {
                          if (val != null) {
                            setModalState(() {
                              tempCountry = val;
                              final states = _getAvailableStatesFor(tempCountry);
                              if (!states.contains(tempState)) {
                                tempState = 'All';
                              }
                              final cities = _getAvailableCitiesFor(tempCountry, tempState);
                              if (!cities.contains(tempCity)) {
                                tempCity = 'All';
                              }
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),

                      // State Dropdown (2nd in Location Hierarchy - Depends on Country)
                      _buildFilterDropdown(
                        context,
                        label: tempCountry == 'All' ? 'State' : 'State ($tempCountry)',
                        value: tempState,
                        items: _getAvailableStatesFor(tempCountry),
                        onChanged: (val) {
                          if (val != null) {
                            setModalState(() {
                              tempState = val;
                              if (tempState != 'All') {
                                final parentC = _findCountryForState(tempState);
                                if (parentC != null) tempCountry = parentC;
                              }
                              final cities = _getAvailableCitiesFor(tempCountry, tempState);
                              if (!cities.contains(tempCity)) {
                                tempCity = 'All';
                              }
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),

                      // City Dropdown (3rd in Location Hierarchy - Depends on State & Country)
                      _buildFilterDropdown(
                        context,
                        label: tempState != 'All' ? 'City ($tempState)' : (tempCountry != 'All' ? 'City ($tempCountry)' : 'City'),
                        value: tempCity,
                        items: _getAvailableCitiesFor(tempCountry, tempState),
                        onChanged: (val) {
                          if (val != null) {
                            setModalState(() {
                              tempCity = val;
                              if (tempCity != 'All') {
                                final loc = _findLocationForCity(tempCity);
                                if (loc != null) {
                                  tempCountry = loc.key;
                                  tempState = loc.value;
                                }
                              }
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 24),

                      // Apply Button
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _selectedCategory = tempCategory;
                            _selectedCity = tempCity;
                            _selectedState = tempState;
                            _selectedCountry = tempCountry;
                          });
                          Navigator.pop(ctx);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.primary,
                          foregroundColor: context.onPrimary,
                          minimumSize: const Size.fromHeight(50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Apply Filters', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterDropdown(BuildContext context, {required String label, required String value, required List<String> items, required ValueChanged<String?> onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: context.inputBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: context.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: value,
              items: items.map((opt) {
                return DropdownMenuItem<String>(
                  value: opt,
                  child: Text(opt, style: TextStyle(fontSize: 14, color: context.textPrimary)),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
