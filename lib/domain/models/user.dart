import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spritzed_app/domain/models/fragrance.dart';

part 'user.freezed.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    required String displayName,
    String? imageUrl,
  }) = _UserModel;

  static const mock = UserModel(
    id: "0",
    displayName: "Liam O.",
    imageUrl: "https://avatar.iran.liara.run/public/boy",
  );

  static const mockTwo = UserModel(
    id: "1",
    displayName: "Tian O.",
    imageUrl: "https://avatar.iran.liara.run/public/girl",
  );

  static const mockThree = UserModel(
    id: "2",
    displayName: "Sarah J.",
    imageUrl: "https://avatar.iran.liara.run/public/girl?username=sarah",
  );

  static const mockFour = UserModel(
    id: "3",
    displayName: "Mike T.",
    imageUrl: "https://avatar.iran.liara.run/public/boy?username=mike",
  );

  static const mockFive = UserModel(
    id: "4",
    displayName: "Emily R.",
    imageUrl: "https://avatar.iran.liara.run/public/girl?username=emily",
  );
}

@freezed
abstract class PostModel with _$PostModel {
  const PostModel._();

  const factory PostModel({
    required String id,
    required UserModel user,
    FragranceModel? fragrance,
    String? content,
    int? rating,
  }) = _PostModel;

  static const mock = PostModel(
    id: "0",
    user: .mock,
    fragrance: .mock,
    rating: 7,
    content:
        "Helllaurrrr this smelled so crazy good it might be my new signature scent in the whole entire world.",
  );

  static const mockTwo = PostModel(
    id: "1",
    user: .mockTwo,
    fragrance: .mockTwo,
    rating: 10,
    content: "Ermmm I think this is going to be my new signature scent.",
  );

  static const mockThree = PostModel(
    id: "2",
    user: .mockThree,
    fragrance: .mockThree,
    rating: 9,
    content:
        "Absolutely in love with the citrus notes in this one! Perfect for summer.",
  );

  static const mockFour = PostModel(
    id: "3",
    user: .mockFour,
    fragrance: .mockFour,
    rating: 8,
    content: "A bit too strong for my taste, but the dry down is amazing.",
  );

  static const mockFive = PostModel(
    id: "4",
    user: .mockFive,
    fragrance: .mock,
    rating: 6,
    content: "It's okay, but I prefer something more floral.",
  );

  static const mockSix = PostModel(
    id: "5",
    user: .mock,
    fragrance: .mockTwo,
    rating: 10,
    content: "Can't get enough of this! Definitely repurchasing.",
  );
}
