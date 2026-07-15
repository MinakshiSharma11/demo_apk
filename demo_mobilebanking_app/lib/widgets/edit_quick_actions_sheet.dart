import 'package:flutter/material.dart';
import '../providers/dashboard_provider.dart';
import '../core/state/change_notifier_provider.dart';

class EditQuickActionsSheet extends StatelessWidget {
  const EditQuickActionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        ChangeNotifierProvider.of<DashboardProvider>(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ReorderableListView.builder(
          shrinkWrap: true,
          itemCount: provider.quickActions.length,
          onReorder: provider.reorder,
          itemBuilder: (context, index) {
            final item = provider.quickActions[index];

            return ListTile(
              key: ValueKey(item.type),
              leading: Icon(item.icon),
              title: Text(item.label),
              trailing: const Icon(Icons.drag_handle),
            );
          },
        ),
      ),
    );
  }
}