import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_text.dart';
import '../widgets/profile_subpage_scaffold.dart';

class LanguageView extends StatefulWidget {
  const LanguageView({super.key});

  @override
  State<LanguageView> createState() => _LanguageViewState();
}

class _LanguageViewState extends State<LanguageView> {
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      title: CustomText(text: "Select Language"),
      child: Column(
        children: [
          _LanguageOptionTile(
            title: 'Arabic',
            flag: 'assets/AE.png',
            isSelected: _selectedLanguage == 'Arabic',
            onTap: () => setState(() => _selectedLanguage = 'Arabic'),
          ),
          _LanguageOptionTile(
            title: 'English',
            flag: 'assets/EG.png',
            isSelected: _selectedLanguage == 'English',
            onTap: () => setState(() => _selectedLanguage = 'English'),
          ),
        ],
      ),
    );
  }
}

class _LanguageOptionTile extends StatelessWidget {
  const _LanguageOptionTile({
    required this.title,
    required this.flag,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String flag;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.asset(flag),
        title: CustomText(text: title),
        trailing: isSelected
            ? const CustomText(text: 'Selected', color: Color(0xff1E7941))
            : const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
