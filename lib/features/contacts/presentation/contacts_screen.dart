import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_drawer.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _searchQuery = '';
  String _selectedFilter = 'All';

  final List<Map<String, String>> _allContacts = [
    {'name': 'Rajesh Kumar', 'phone': '+91 9876543210', 'company': 'Tech Corp', 'tag': 'Interested'},
    {'name': 'Priya Sharma', 'phone': '+91 9812345678', 'company': 'Global Media', 'tag': 'Callback'},
    {'name': 'Amit Patel', 'phone': '+91 9988776655', 'company': 'Innovate Inc', 'tag': 'Interested'},
    {'name': 'Sneha Reddy', 'phone': '+91 9765432109', 'company': 'Apex Logistics', 'tag': 'Uncalled'},
    {'name': 'Vikram Singh', 'phone': '+91 9654321098', 'company': 'Zenith Solutions', 'tag': 'Not Interested'},
  ];

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    final filteredContacts = _allContacts.where((c) {
      final matchesSearch = c['name']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c['phone']!.contains(_searchQuery);
      final matchesFilter = _selectedFilter == 'All' || c['tag'] == _selectedFilter;
      return matchesSearch && matchesFilter;
    }).toList();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.go('/home');
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: colors.background,
        drawer: const AppDrawer(),
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/home'),
          ),
          title: const Text('Contacts'),
          actions: [
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Input Field
                TextField(
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search contacts by name or phone...',
                    hintStyle: AppTextStyles.bodyMedium(colors.textSecondary),
                    prefixIcon: Icon(Icons.search, color: colors.textSecondary),
                    filled: true,
                    fillColor: colors.surface,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colors.outline),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colors.primary, width: 1.5),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Filter Chips Row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'Interested', 'Callback', 'Uncalled'].map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: isSelected,
                          selectedColor: colors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : colors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (val) {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),

                // Contacts List
                Expanded(
                  child: filteredContacts.isEmpty
                      ? Center(
                          child: Text(
                            'No contacts found',
                            style: AppTextStyles.bodyMedium(colors.textSecondary),
                          ),
                        )
                      : ListView.separated(
                          itemCount: filteredContacts.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final c = filteredContacts[index];
                            final tagColor = c['tag'] == 'Interested'
                                ? colors.success
                                : c['tag'] == 'Callback'
                                    ? colors.warning
                                    : colors.textSecondary;

                            return AppCard(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 22,
                                    backgroundColor: colors.primaryContainer,
                                    child: Text(
                                      c['name']![0],
                                      style: AppTextStyles.titleMedium(colors.primary),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          c['name']!,
                                          style: AppTextStyles.titleMedium(colors.textPrimary),
                                        ),
                                        Text(
                                          '${c['phone']} • ${c['company']}',
                                          style: AppTextStyles.bodySmall(colors.textSecondary),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: tagColor.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      c['tag']!,
                                      style: AppTextStyles.bodySmall(tagColor).copyWith(fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: const Icon(Icons.call, color: Colors.green, size: 20),
                                    onPressed: () => _openUrl('tel:${c['phone']}'),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(
                                  delay: Duration(milliseconds: 50 * index),
                                ).slideY(begin: 0.1, end: 0);
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
