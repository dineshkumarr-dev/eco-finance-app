import 'package:eco_finance_app/shared/core_imports.dart';
import 'package:flutter/material.dart';

class ProfileSection extends StatelessWidget {
  final String name;

  const ProfileSection({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: DashboardDecorations.profileAvatar(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          padding: DashboardPaddings.profileAvatar,
          child: Text(
            name.isNotEmpty ? name[0].toUpperCase() : '',
            style: DashboardTextStyles.profileAvatar(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
        SizedBox(width: 6.w),
        Text(
          name,
          style: DashboardTextStyles.userName(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        Spacer(),
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.notifications,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ],
    );
  }
}
