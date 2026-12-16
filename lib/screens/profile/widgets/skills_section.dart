import 'package:material_ui/material_ui.dart';
import 'package:responsive_profile/screens/profile/widgets/utils.dart';

class SkillChip extends StatelessWidget{
  const SkillChip({super.key, required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle('Skills'),
        SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for(final skill in skills)...[
              Chip(
                label: Text(skill),
                backgroundColor: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.15),
                side: BorderSide.none,
              )
            ],
          ],
        )
      ],
    );
  }
}