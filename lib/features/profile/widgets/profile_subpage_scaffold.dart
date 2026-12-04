import 'package:flutter/material.dart';
import 'package:wishbin/core/themes/app_theme.dart';
import 'package:wishbin/shared/custom_text.dart';

class ProfileSubpageScaffold extends StatelessWidget {
  const ProfileSubpageScaffold({super.key, required this.child, this.title});

  final Widget child;
  final Widget? title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: title,
        centerTitle: true,
        backgroundColor: AppTheme.light.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: CircleAvatar(
            radius: 10,
            backgroundColor: Colors.white,
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.replay_rounded, size: 24),
            ),
          ),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(padding: const EdgeInsets.all(16), child: child),
              ),
            );
          },
        ),
      ),
    );
  }
}
