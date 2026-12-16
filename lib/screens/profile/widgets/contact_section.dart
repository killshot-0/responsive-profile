import 'package:material_ui/material_ui.dart';
import 'package:responsive_profile/screens/profile/widgets/utils.dart';

class ContactSection extends StatelessWidget{
  const ContactSection({super.key, required this.contacts});

  final ContactInfo contacts;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle('Contacts'),
        SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.email_outlined, size: 20, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Text(contacts.email, style: Theme.of(context).textTheme.bodyMedium)
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.phone_outlined, size: 20, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Text(contacts.phone, style: Theme.of(context).textTheme.bodyMedium)
          ],
        ),
        const SizedBox(height: 10),
        for(final social in contacts.socials)...[
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Copied')),
            ),
            child: Row(
              children: [
                Icon(social.icon, size: 20, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 12),
                Text(social.label, style: Theme.of(context).textTheme.bodyMedium)
              ],
            ),
          ),
          const SizedBox(height: 20),
        ]
      ],
    );
  }
}

class ContactInfo{

  const ContactInfo({required this.email, required this.phone, required this.socials,});

  final String email;
  final String phone;
  final List<SocialLink> socials;
}

class SocialLink{
  const SocialLink({required this.label, required this.icon, required this.url,});

  final String label;
  final IconData icon;
  final String url;
}