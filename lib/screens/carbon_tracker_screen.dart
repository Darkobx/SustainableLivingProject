import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../models/carbon_entry.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// Module 1 — Carbon Footprint Tracker.
class CarbonTrackerScreen extends StatelessWidget {
  const CarbonTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final byCat = state.carbonByCategory();

    return Scaffold(
      appBar: AppBar(title: const Text('Carbon Footprint Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Log activity'),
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
                    const Text('Total estimated footprint',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Text(
                      '${state.totalCarbonKg.toStringAsFixed(1)} kg CO₂e',
                      style: const TextStyle(
                          color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'This week: ${state.carbonThisWeekKg().toStringAsFixed(1)} kg CO₂e',
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (byCat.isNotEmpty) ...[
            const SectionHeader('By category', icon: Icons.pie_chart_outline),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: byCat.entries.map((e) {
                  final fraction = state.totalCarbonKg == 0 ? 0.0 : e.value / state.totalCarbonKg;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.key, style: const TextStyle(fontWeight: FontWeight.w600)),
                            Text('${e.value.toStringAsFixed(1)} kg'),
                          ],
                        ),
                        const SizedBox(height: 4),
                        LabeledProgress(value: fraction),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
          const SectionHeader('History', icon: Icons.history),
          if (state.carbonEntries.isEmpty)
            const EmptyState(
              message: 'No activities logged yet.\nTap “Log activity” to start tracking.',
              icon: Icons.eco_outlined,
            )
          else
            ...state.carbonEntries.map((e) => _EntryTile(entry: e)),
          const SizedBox(height: 12),
          const _InsightCard(),
        ],
      ),
    );
  }

  void _openAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _AddActivitySheet(),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry});
  final CarbonEntry entry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.mint,
            child: Icon(_iconFor(entry.category), color: AppColors.forest, size: 20),
          ),
          title: Text(entry.label),
          subtitle: Text('${entry.category} • ${entry.amount.toStringAsFixed(0)}'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${entry.kgCo2.toStringAsFixed(1)} kg',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forest)),
              InkWell(
                onTap: () => context.read<AppState>().removeCarbonEntry(entry.id),
                child: const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(Icons.delete_outline, size: 18, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static IconData _iconFor(String category) {
    switch (category) {
      case 'Transportation':
        return Icons.directions_car;
      case 'Energy':
        return Icons.bolt;
      case 'Food':
        return Icons.restaurant;
      case 'Shopping':
        return Icons.shopping_bag;
      default:
        return Icons.eco;
    }
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        color: AppColors.paleGreen,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.lightbulb_outline, color: AppColors.sun),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Tip: swapping two red-meat meals a week for vegetarian options can save '
                  'over 13 kg CO₂e — more than a 60 km car trip.',
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddActivitySheet extends StatefulWidget {
  const _AddActivitySheet();

  @override
  State<_AddActivitySheet> createState() => _AddActivitySheetState();
}

class _AddActivitySheetState extends State<_AddActivitySheet> {
  late CarbonFactor _factor = MockData.carbonFactors.first;
  final _amountController = TextEditingController(text: '1');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final amount = double.tryParse(_amountController.text) ?? 0;
    final estimate = amount * _factor.factor;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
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
                    color: AppColors.mint,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Log an activity', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              DropdownButtonFormField<CarbonFactor>(
                initialValue: _factor,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Activity'),
                items: MockData.carbonFactors
                    .map((f) => DropdownMenuItem(
                          value: f,
                          child: Text('${f.label} (${f.category})',
                              overflow: TextOverflow.ellipsis),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _factor = v!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Amount (${_factor.unit})',
                  suffixText: _factor.unit,
                ),
                onChanged: (_) => setState(() {}),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  if (n == null || n <= 0) return 'Enter a positive number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.mint.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Estimated: ${estimate.toStringAsFixed(2)} kg CO₂e',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forest),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  child: const Text('Add to footprint'),
                ),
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
    final amount = double.parse(_amountController.text);
    final entry = CarbonEntry(
      id: 'ce${DateTime.now().microsecondsSinceEpoch}',
      category: _factor.category,
      label: _factor.label,
      amount: amount,
      kgCo2: amount * _factor.factor,
      date: DateTime.now(),
    );
    context.read<AppState>().addCarbonEntry(entry);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Activity logged')),
    );
  }
}
