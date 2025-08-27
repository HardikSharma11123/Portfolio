import 'package:flutter/material.dart';
import 'package:portfolio/proj-details/details.dart';

class ProjectsSections extends StatefulWidget {
  const ProjectsSections({super.key});

  @override
  State<ProjectsSections> createState() => _ProjectsSectionsState();
}

class _ProjectsSectionsState extends State<ProjectsSections>
    with SingleTickerProviderStateMixin {
  final hoveredIndex = ValueNotifier<int?>(null);
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    hoveredIndex.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.all(screenWidth < 500 ? 16 : 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          FadeTransition(
            opacity: _controller,
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF64B5F6), Color(0xFF9C27B0)],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Projects',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Projects Grid
          FadeTransition(
            opacity: _controller,
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:
                    screenWidth < 600
                        ? 4
                        : screenWidth < 900
                        ? 2
                        : 3,
                crossAxisSpacing: 30,
                mainAxisSpacing: 40,
                childAspectRatio: 0.8,
              ),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];

                return MouseRegion(
                  onEnter: (_) => hoveredIndex.value = index,
                  onExit: (_) => hoveredIndex.value = null,
                  child: ValueListenableBuilder<int?>(
                    valueListenable: hoveredIndex,
                    builder: (context, hoverIdx, _) {
                      final isHovered = hoverIdx == index;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        transform:
                            Matrix4.identity()..scale(isHovered ? 1.02 : 1.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [Colors.grey[900]!, Colors.grey[800]!],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (project['color'] as Color).withOpacity(
                                isHovered ? 0.3 : 0.1,
                              ),
                              blurRadius: isHovered ? 20 : 10,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => _showProjectDetails(context, project),
                            borderRadius: BorderRadius.circular(16),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Icon and Title
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: (project['color'] as Color)
                                              .withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Icon(
                                          project['icon'] as IconData,
                                          color: project['color'] as Color,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          project['title'] as String,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  // Description
                                  Expanded(
                                    child: Text(
                                      project['description'] as String,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.white70,
                                        height: 1.4,
                                      ),
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  // Tech Stack
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      project['tech'] as String,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: project['color'] as Color,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  // Action Buttons
                                  Row(
                                    children: [
                                      _buildActionButton(
                                        icon: Icons.code,
                                        label: 'Code',
                                        onTap:
                                            () => _openUrl(
                                              project['github'] as String?,
                                            ),
                                        color: project['color'] as Color,
                                      ),
                                      const SizedBox(width: 8),
                                      if (project['live'] != null)
                                        _buildActionButton(
                                          icon: Icons.launch,
                                          label: 'Live',
                                          onTap:
                                              () => _openUrl(
                                                project['live'] as String?,
                                              ),
                                          color: project['color'] as Color,
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: color.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProjectDetails(BuildContext context, Map<String, dynamic> project) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                Icon(
                  project['icon'] as IconData,
                  color: project['color'] as Color,
                ),
                const SizedBox(width: 8),
                Text(
                  project['title'] as String,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project['description'] as String,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                Text(
                  'Technologies: ${project['tech'] as String}',
                  style: TextStyle(
                    color: project['color'] as Color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _openUrl(String? url) {
    if (url != null) {
      debugPrint('Opening URL: $url');
    }
  }
}
