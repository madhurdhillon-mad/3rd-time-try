import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import 'home_screen.dart';
import 'focus_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  int _selectedTab = 0;
  int _currentNavIndex = 1;
  final List<String> _tabs = ['All Notes', 'Personal', 'Work', 'Ideas'];

  final List<Map<String, dynamic>> _notes = [
    {
      'title': 'Project Echor UI',
      'body': 'Reviewing the new design system components and colo...',
      'category': 'WORK',
      'time': '2h ago',
      'hasImage': true,
      'imageColor': const Color(0xFFE8D5C4),
    },
    {
      'title': 'Weekly Groceries',
      'body': 'Oat milk, Organic Spinach, Sourdough bread, Avocados, Gre...',
      'category': 'PERSONAL',
      'time': 'Yesterday',
      'hasImage': false,
      'imageColor': null,
    },
    {
      'title': 'App Idea:\nEcoTrack',
      'body': 'A simplified way to track carbon footprint through daily habits an...',
      'category': 'IDEAS',
      'time': '3 days ago',
      'hasImage': true,
      'imageColor': const Color(0xFFD4C5A9),
    },
    {
      'title': 'Meeting:\nStrategy',
      'body': 'Key takeaways from the Monday morning sync with the product team...',
      'category': 'WORK',
      'time': '5 days ago',
      'hasImage': false,
      'imageColor': null,
    },
    {
      'title': 'Reading List\n2024',
      'body': '1. Atomic Habits (re-read), 2. Designing for Emotion, 3. The Lean...',
      'category': 'PERSONAL',
      'time': 'Oct 12',
      'hasImage': false,
      'imageColor': null,
    },
    {
      'title': '',
      'body': '',
      'category': '',
      'time': '',
      'hasImage': false,
      'imageColor': null,
      'isQuickDraft': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDF2FF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.article_outlined,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Echor Notes',
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.search, color: AppColors.textSecondary, size: 24),
                      const SizedBox(width: 16),
                      Icon(Icons.more_vert, color: AppColors.textSecondary, size: 24),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Tabs
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _tabs.asMap().entries.map((entry) {
                        final index = entry.key;
                        final tab = entry.value;
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index < _tabs.length - 1 ? 24 : 0,
                          ),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedTab = index),
                            child: Column(
                              children: [
                                Text(
                                  tab,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: _selectedTab == index
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: _selectedTab == index
                                        ? AppColors.primary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  height: 2.5,
                                  width: tab.length * 8.0,
                                  decoration: BoxDecoration(
                                    color: _selectedTab == index
                                        ? AppColors.primary
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Divider(
                    color: AppColors.border.withOpacity(0.5),
                    height: 1,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Notes Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SingleChildScrollView(
                  child: _buildNotesGrid(),
                ),
              ),
            ),
          ],
        ),
      ),
      // FAB
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        elevation: 6,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      // Bottom Navigation
    );
  }

  Widget _buildNotesGrid() {
    // Masonry-style layout with two columns
    List<Widget> leftColumn = [];
    List<Widget> rightColumn = [];

    for (int i = 0; i < _notes.length; i++) {
      final note = _notes[i];
      final widget = Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: note.containsKey('isQuickDraft') && note['isQuickDraft'] == true
            ? _buildQuickDraftCard()
            : _buildNoteCard(
                title: note['title'],
                body: note['body'],
                category: note['category'],
                time: note['time'],
                hasImage: note['hasImage'],
                imageColor: note['imageColor'],
              ),
      );

      if (i % 2 == 0) {
        leftColumn.add(widget);
      } else {
        rightColumn.add(widget);
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(children: leftColumn),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(children: rightColumn),
        ),
      ],
    );
  }

  Widget _buildNoteCard({
    required String title,
    required String body,
    required String category,
    required String time,
    required bool hasImage,
    Color? imageColor,
  }) {
    Color categoryColor;
    switch (category) {
      case 'WORK':
        categoryColor = AppColors.primary;
        break;
      case 'PERSONAL':
        categoryColor = AppColors.featureGreenIcon;
        break;
      case 'IDEAS':
        categoryColor = AppColors.featureOrangeIcon;
        break;
      default:
        categoryColor = AppColors.textMuted;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasImage)
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                color: imageColor ?? const Color(0xFFE8D5C4),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  topRight: Radius.circular(14),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.image_outlined,
                  color: Colors.white.withOpacity(0.6),
                  size: 32,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
                if (body.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    body,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      category,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: categoryColor,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      time,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickDraftCard() {
    return CustomPaint(
      painter: DashedRectPainter(
        color: AppColors.border,
        strokeWidth: 1.5,
        gap: 6,
      ),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add,
                color: AppColors.textMuted,
                size: 28,
              ),
              const SizedBox(height: 6),
              Text(
                'Quick Draft',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primary : AppColors.textMuted,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? AppColors.primary : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  DashedRectPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.gap = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(14),
      ));

    // Simple dash logic
    final dashPath = Path();
    double distance = 0.0;
    for (final metric in path.computeMetrics()) {
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + gap),
          Offset.zero,
        );
        distance += gap * 2;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedRectPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.gap != gap;
  }
}
