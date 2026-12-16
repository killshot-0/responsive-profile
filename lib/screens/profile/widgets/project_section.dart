import 'package:material_ui/material_ui.dart';
import 'package:responsive_profile/screens/profile/widgets/utils.dart';

class ProjectSection extends StatelessWidget{
  const ProjectSection({super.key, required this.projects});

  final List<Project> projects;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle('Projects'),
        const SizedBox(height: 12),
        for(final project in projects)
          Card(
            key: ValueKey(project.title),
            // color: Theme.of(context).colorScheme.secondary,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(project.title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(project.description, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for(final category in project.categories)
                        Chip(
                          label: Text(category),
                          backgroundColor: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.15),
                          side: BorderSide.none,
                        ),
                    ],
                  ),
                ],
              ),
            )
          ),
          const SizedBox(height: 12),
      ],
    );
  }
}

class Project {
  const Project({
    required this.title,
    required this.description,
    required this.categories,
  });

  final String title;
  final String description;
  final List<String> categories;
}