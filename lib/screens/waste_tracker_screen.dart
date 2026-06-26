import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/waste_entry.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// Module 5 — Waste Reduction Tracker.
class WasteTrackerScreen extends StatelessWidget {
  const WasteTrackerScreen({super.key});

  static const streams = ['Recycle', 'Compost', 'Reuse', 'Landfill'];

  static Color colorFor(String stream) {
    switch (stream) {
      case 'Recycle':
        return AppColors.water;
      case 'Compost':
        return AppColors.leaf;
      case 'Reuse':
        return AppColors.sun;
      default:
        return AppColors.earth;
    }
  }

  static IconData iconFor(String stream) {
    switch (stream) {
      case 'Recycle':
        return Icons.recycling;
      case 'Compost':
        return Icons.compost;
      case 'Reuse':
        return Icons.autorenew;
      default:
        return Icons.delete_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Waste Reduction Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Log waste'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 90),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Card(
              color: AppColors.forest,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Waste diversion rate',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Text('${(state.diversionRate * 100).toStringAsFixed(0)}%',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Share kept out of landfill (recycled, composted, reused)',
                        style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                  ],
                ),
              ),
            ),
          ),
          const SectionHeader('By stream', icon: Icons.delete_sweep_outlined),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: streams.map((s) {
                return StatCard(
                  label: s,
                  value: '${state.wasteByStream(s).toStringAsFixed(1)} kg',
                  icon: iconFor(s),
                  color: colorFor(s),
                );
              }).toList(),
            ),
          ),
          const SectionHeader('Log', icon: Icons.history),
          if (state.wasteEntries.isEmpty)
            const EmptyState(
              message: 'No waste logged yet.\nTrack what you recycle, compost, reuse or bin.',
              icon: Icons.recycling,
            )
          else
            ...state.wasteEntries.map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorFor(e.stream).withValues(alpha: 0.18),
                      child: Icon(iconFor(e.stream), color: colorFor(e.stream), size: 20),
                    ),
                    title: Text(e.label),
                    subtitle: Text(e.stream),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${e.kg.toStringAsFixed(1)} kg',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 18, color: Colors.grey),
                          onPressed: () => context.read<AppState>().removeWasteEntry(e.id),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _openAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _AddWasteSheet(),
    );
  }
}

class _AddWasteSheet extends StatefulWidget {
  const _AddWasteSheet();

  @override
  State<_AddWasteSheet> createState() => _AddWasteSheetState();
}

class _AddWasteSheetState extends State<_AddWasteSheet> {
  String _stream = WasteTrackerScreen.streams.first;
  final _labelController = TextEditingController();
  final _kgController = TextEditingController(text: '1');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _labelController.dispose();
    _kgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.paleGreen,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.mint, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),
              Text('Log waste', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: WasteTrackerScreen.streams.map((s) {
                  final selected = s == _stream;
                  return ChoiceChip(
                    label: Text(s),
                    selected: selected,
                    onSelected: (_) => setState(() => _stream = s),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _labelController,
                decoration: const InputDecoration(
                    labelText: 'Item', hintText: 'e.g. Glass bottles'),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _kgController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Weight', suffixText: 'kg'),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  if (n == null || n <= 0) return 'Enter a positive number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: _save, child: const Text('Add entry')),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AppState>().addWasteEntry(WasteEntry(
          id: 'we${DateTime.now().microsecondsSinceEpoch}',
          stream: _stream,
          label: _labelController.text.trim(),
          kg: double.parse(_kgController.text),
          date: DateTime.now(),
        ));
    Navigator.pop(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Waste logged')));
  }
}
