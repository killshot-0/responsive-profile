import 'package:material_ui/material_ui.dart';

class SectionTitle extends StatelessWidget{
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  } 
}

class ProfileHeader extends StatelessWidget{
  const ProfileHeader({super.key, required this.name, required this.role, required this.imagePath});

  final String name;
  final String role;
  final String imagePath;

  @override
  Widget build(BuildContext context){
    final isNarrow = MediaQuery.of(context).size.width < 600;
    if(isNarrow){
      return Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Theme.of(context).colorScheme.secondary,
            backgroundImage: AssetImage(imagePath),
          ),
          SizedBox(width: 20),
          Column(
            children: [
              Text(name, style: Theme.of(context).textTheme.bodyMedium),
              Text(role, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ],
      );
    }

    return Column(
      children: [
        CircleAvatar(
            radius: 30,
            backgroundColor: Theme.of(context).colorScheme.secondary,
            backgroundImage: AssetImage(imagePath),
        ),
        SizedBox(height: 20),
        Text(name, style: Theme.of(context).textTheme.bodyMedium),
        Text(role, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class AboutMe extends StatelessWidget{
  const AboutMe({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle('About Me'),
        Text(description, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}