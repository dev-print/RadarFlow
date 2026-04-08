import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/constants/app_colors.dart';

class _SearchResult {
  const _SearchResult({
    required this.displayName,
    required this.lat,
    required this.lng,
  });
  final String displayName;
  final double lat;
  final double lng;
}

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key, required this.onDestinationSelected});
  final void Function(double lat, double lng, String name) onDestinationSelected;

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  List<_SearchResult> _results = [];
  bool _loading = false;
  bool _showResults = false;

  Future<void> _search(String query) async {
    if (query.length < 3) {
      setState(() => _results = []);
      return;
    }
    setState(() => _loading = true);
    try {
      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/search'
        '?q=${Uri.encodeComponent(query)}&format=json&limit=5',
      );
      final response = await http.get(uri, headers: {
        'User-Agent': 'RadarFlow/1.0 (contact@radarflow.app)',
      });
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        setState(() {
          _results = data.map((item) {
            final m = item as Map<String, dynamic>;
            return _SearchResult(
              displayName: m['display_name'] as String,
              lat: double.parse(m['lat'] as String),
              lng: double.parse(m['lon'] as String),
            );
          }).toList();
        });
      }
    } catch (_) {
      // silently fail
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Search field
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 12,
              ),
            ],
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focus,
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Ziel suchen…',
              hintStyle: TextStyle(color: AppColors.textHint, fontSize: 15),
              prefixIcon: const Icon(Icons.search, color: AppColors.primary, size: 20),
              suffixIcon: _loading
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, color: AppColors.textSecondary, size: 18),
                          onPressed: () {
                            _controller.clear();
                            setState(() {
                              _results = [];
                              _showResults = false;
                            });
                          },
                        )
                      : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onChanged: (v) {
              setState(() => _showResults = v.isNotEmpty);
              _search(v);
            },
          ),
        ),

        // Results dropdown
        if (_showResults && _results.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 12),
              ],
            ),
            child: Column(
              children: _results.map((r) {
                return InkWell(
                  onTap: () {
                    _controller.clear();
                    _focus.unfocus();
                    setState(() {
                      _results = [];
                      _showResults = false;
                    });
                    widget.onDestinationSelected(r.lat, r.lng, r.displayName);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: AppColors.primary, size: 18),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            r.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
