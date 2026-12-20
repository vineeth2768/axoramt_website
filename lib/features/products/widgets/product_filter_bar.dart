import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/category.dart';
import '../../../data/models/product.dart';

/// Search box, optional category chips and availability filter.
/// Stateless about filtering itself – it reports changes to its parent,
/// which forwards them to a provider.
class ProductFilterBar extends StatefulWidget {
  const ProductFilterBar({
    super.key,
    required this.query,
    required this.onSearch,
    required this.availability,
    required this.onAvailabilityChanged,
    required this.resultCount,
    required this.onClear,
    required this.hasActiveFilters,
    this.categories,
    this.selectedCategoryId,
    this.onCategoryChanged,
    this.searchHint = 'Search machines, e.g. excavator, generator…',
  });

  final String query;
  final ValueChanged<String> onSearch;
  final Availability? availability;
  final ValueChanged<Availability?> onAvailabilityChanged;
  final int resultCount;
  final VoidCallback onClear;
  final bool hasActiveFilters;

  /// When null, the category chips are hidden (e.g. on a category page).
  final List<ProductCategory>? categories;
  final String? selectedCategoryId;
  final ValueChanged<String?>? onCategoryChanged;
  final String searchHint;

  @override
  State<ProductFilterBar> createState() => _ProductFilterBarState();
}

class _ProductFilterBarState extends State<ProductFilterBar> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.query);
  Timer? _debounce;

  @override
  void didUpdateWidget(covariant ProductFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Keep the field in sync when filters are cleared from outside.
    if (widget.query != _controller.text.trim() && widget.query.isEmpty) {
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {}); // updates the clear (×) icon
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 250),
      () => widget.onSearch(value),
    );
  }

  void _clearSearch() {
    _debounce?.cancel();
    _controller.clear();
    setState(() {});
    widget.onSearch('');
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    final search = TextField(
      controller: _controller,
      onChanged: _onChanged,
      onSubmitted: widget.onSearch,
      textInputAction: TextInputAction.search,
      maxLength: 80,
      style: AppText.body(size: 16, color: AppColors.text),
      decoration: AppTheme.inputDecoration(
        label: 'Search products',
        hint: widget.searchHint,
        prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Clear search',
                icon: const Icon(Icons.close, size: 20),
                onPressed: _clearSearch,
              ),
      ).copyWith(counterText: ''),
    );

    final availability = _AvailabilityDropdown(
      value: widget.availability,
      onChanged: widget.onAvailabilityChanged,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile) ...[
          search,
          const SizedBox(height: 12),
          availability,
        ] else
          Row(
            children: [
              Expanded(child: search),
              const SizedBox(width: 16),
              SizedBox(width: 260, child: availability),
            ],
          ),
        if (widget.categories != null) ...[
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: 'All',
                selected: widget.selectedCategoryId == null,
                onTap: () => widget.onCategoryChanged?.call(null),
              ),
              for (final c in widget.categories!)
                _FilterChip(
                  label: c.name,
                  selected: widget.selectedCategoryId == c.id,
                  onTap: () => widget.onCategoryChanged?.call(c.id),
                ),
            ],
          ),
        ],
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: Text(
                '${widget.resultCount} '
                '${widget.resultCount == 1 ? 'product' : 'products'}',
                style: AppText.label(size: 15, color: AppColors.textMuted),
              ),
            ),
            if (widget.hasActiveFilters)
              TextButton(
                onPressed: () {
                  _debounce?.cancel();
                  _controller.clear();
                  widget.onClear();
                },
                child: const Text('CLEAR FILTERS'),
              ),
          ],
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.steel : AppColors.white,
        shape: Border.all(
          color: selected ? AppColors.steel : AppColors.border,
        ),
        child: InkWell(
          onTap: onTap,
          hoverColor: AppColors.surface,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            child: Text(
              label.toUpperCase(),
              style: AppText.label(
                size: 13.5,
                color: selected ? AppColors.white : AppColors.steel,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AvailabilityDropdown extends StatelessWidget {
  const _AvailabilityDropdown({required this.value, required this.onChanged});

  final Availability? value;
  final ValueChanged<Availability?> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: AppTheme.inputDecoration(label: 'Availability').copyWith(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Availability?>(
          value: value,
          isExpanded: true,
          borderRadius: BorderRadius.zero,
          style: AppText.body(size: 16, color: AppColors.text),
          items: [
            const DropdownMenuItem<Availability?>(
              value: null,
              child: Text('Any availability'),
            ),
            for (final a in Availability.values)
              DropdownMenuItem<Availability?>(value: a, child: Text(a.label)),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}
