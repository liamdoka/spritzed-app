import 'package:flutter/material.dart';
import 'package:spritzed_app/domain/models/fragrance.dart';
import 'package:spritzed_app/ui/theme/sizes.dart';
import 'package:spritzed_app/utils/theme_extensions.dart';

class FragranceNotesWidget extends StatelessWidget {
  final FragranceNotesModel notesModel;
  const FragranceNotesWidget({super.key, required this.notesModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Spacing.xxs,
      crossAxisAlignment: .stretch,
      children: [
        Text("Notes", style: context.fonts.headlineSmall),
        switch (notesModel) {
          SimpleFragranceNotesModel(:final notes) => _buildSimpleNotes(
            context,
            notes,
          ),
          ComplexFragranceNotesModel() => _buildComplexNotes(
            context,
            notesModel as ComplexFragranceNotesModel,
          ),
        },
      ],
    );
  }

  Widget _buildSimpleNotes(BuildContext context, List<FragranceNote> notes) {
    return Wrap(
      alignment: .center,
      spacing: Spacing.xs,
      runSpacing: Spacing.xxs,
      children: notes.map((note) => _buildNote(context, note.name)).toList(),
    );
  }

  Widget _buildComplexNotes(
    BuildContext context,
    ComplexFragranceNotesModel complexModel,
  ) {
    return DefaultTextStyle(
      style: context.fonts.titleSmall ?? const TextStyle(),
      child: Column(
        spacing: Spacing.sm,
        children: [
          const Text("Top notes"),
          _buildSimpleNotes(context, complexModel.topNotes),
          const Text("Middle notes"),
          _buildSimpleNotes(context, complexModel.middleNotes),
          const Text("Base notes"),
          _buildSimpleNotes(context, complexModel.baseNotes),
        ],
      ),
    );
  }

  Widget _buildNote(BuildContext context, String name) {
    return Container(
      padding: const .symmetric(horizontal: Spacing.sm, vertical: Spacing.xxs),
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: Rounding.full,
      ),
      child: Text(
        name,
        style: context.fonts.labelLarge?.copyWith(
          color: context.colors.onPrimaryContainer,
          fontWeight: .bold,
        ),
      ),
    );
  }
}
