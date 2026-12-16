import 'package:material_ui/material_ui.dart';
import 'package:responsive_profile/screens/profile/widgets/contact_section.dart';
import 'widgets/utils.dart';
import 'widgets/skills_section.dart';
import 'widgets/project_section.dart';


final themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);

class ProfileScreen extends StatelessWidget{
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
        ],
      ),    //make sure to add an Icon for switching between dark and light mode
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constrains){

            final isNarrow = constrains.maxWidth < 600;
            const description = 'I come from an electrical engineering background, where I learned to think in systems, signals, and constraints. I then moved into backend development, building APIs, databases, and server logic. Now I\'m learning mobile app development to bring those skills to the screen, and to build apps that are fast, reliable, and easy to use.';
            const skills = ['Dart', 'Typescript', 'Postgres', 'Flutter', 'Backend', 'Electrical Engineering', 'Git', 'Next.js', 'Node.js',];
            const projects = [
              Project(
                title: 'Freelance Backend Api',
                description: 'A backend service that handles client projects, invoices, and deliverables for freelancers, with secure authentication, role-based access, and a REST API documented for mobile clients. It\'s built to be consumed by a Flutter app, so it covers database design, validation, and error handling end to end.',
                categories: ['Typescript', 'Postgres', 'Backend']
                ),
              Project(
                title: 'Student Dashboard UI',
                description: 'A Flutter student dashboard with a responsive profile screen, course cards with progress tracking, a skills section built with wrapped chips, and light and dark themes. It\'s a UI-focused project that shows layout, theming, and state handling across phone and tablet widths.',
                categories: ['Dart', 'Flutter', 'Git',]
                ),
              Project(
                title: 'Home Energy Monitor',
                description: 'A Flutter app that connects to a sensor (such as an ESP32 with a current sensor) through a backend API, and shows live and historical electricity usage per appliance. It sends alerts when consumption spikes, and includes charts of daily and monthly trends with estimated cost.',
                categories: ['Electrical Engineering', 'Git', 'Backend', 'Flutter', 'Dart']
                ),
            ];

            const contacts = ContactInfo(
              email: "eyosik55@gmail.com", 
              phone: "0909832594", 
              socials: [
                SocialLink(label: "GitHub", icon: Icons.code, url: "https://github.com/killshot-0")
              ]
            );

            final sections = [
              const ProfileHeader(name: 'Eyosiyas Getachew', role: "Software Developer", imagePath: "assets/images/avatar.png"),
              const AboutMe(description: description),
              const SkillChip(skills: skills),
              const ProjectSection(projects: projects),
              const ContactSection(contacts: contacts),
            ];

            if(isNarrow){
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  sections[0],
                  SizedBox(height: 20),
                  sections[1],
                  SizedBox(height: 20),
                  sections[2],
                  SizedBox(height: 20),
                  sections[3],
                  SizedBox(height: 20),
                  sections[4],
                ]
              );
            }

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          child: sections[0],
                        ),
                        SizedBox(height: 12),
                        sections[1],
                      ]
                    )
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ListView(
                      children: [
                        sections[2],
                        SizedBox(height: 12),
                        sections[3],
                        SizedBox(height: 12),
                        sections[4],
                      ]
                    )
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}