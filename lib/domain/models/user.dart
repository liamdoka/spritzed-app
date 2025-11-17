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
    content:
        "Helllaurrrr this smelled so crazy good it might be my new signature scent in the whole entire world.",
  );
}
