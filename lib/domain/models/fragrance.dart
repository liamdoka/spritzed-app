import 'package:freezed_annotation/freezed_annotation.dart';

part 'fragrance.freezed.dart';
// part 'fragrance.g.dart';

enum FragranceConcentration { parfum, edp, edt, edc, eauFriache }

enum FragranceNote {
  freesia,
  pear,
  melon,
  rose,
  musk,
  patchouli,
  rhubarb,
  amber,
}

@freezed
abstract class FragranceModel with _$FragranceModel {
  const factory FragranceModel({
    required String id,
    required String name,
    required String house,
    required FragranceNotesModel notes,
    required FragranceConcentration concentration,
    String? imagePath,
    String? imageUrl,
  }) = _FragranceModel;

  const FragranceModel._();

  static const mock = FragranceModel(
    id: "0",
    name: "English Pear & Freesia",
    house: "Jo Malone",
    concentration: .edp,
    notes: .mockComplex,
    imagePath: "assets/images/jo-malone.webp",
  );

  static const mockTwo = FragranceModel(
    id: "1",
    name: "Cashmere Kumquat",
    house: "Korres",
    concentration: .edt,
    notes: .mockSimple,
    imagePath: "assets/images/korres.webp",
  );

  static const mockThree = FragranceModel(
    id: "2",
    name: "Mandarin & Green Tea",
    house: "Acca Kappa",
    concentration: .edp,
    notes: .mockComplex,
    imagePath: "assets/images/acca-kappa.webp",
  );

  static const mockFour = FragranceModel(
    id: "3",
    name: "Bulletproof",
    house: "Tokyo Milk",
    concentration: .edp,
    notes: .mockSimple,
    imagePath: "assets/images/tokyomilk.webp",
  );
}

@freezed
sealed class FragranceNotesModel with _$FragranceNotesModel {
  const factory FragranceNotesModel.simple({
    @Default([]) List<FragranceNote> notes,
  }) = SimpleFragranceNotesModel;

  const factory FragranceNotesModel.complex({
    @Default([]) List<FragranceNote> topNotes,
    @Default([]) List<FragranceNote> middleNotes,
    @Default([]) List<FragranceNote> baseNotes,
  }) = ComplexFragranceNotesModel;

  const FragranceNotesModel._();

  static const mockComplex = FragranceNotesModel.complex(
    topNotes: [.pear, .melon],
    middleNotes: [.freesia, .rose],
    baseNotes: [.musk, .patchouli, .rhubarb, .amber],
  );

  static const mockSimple = FragranceNotesModel.simple(
    notes: [.pear, .freesia, .musk],
  );
}
