import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_details_model.freezed.dart';
part 'user_details_model.g.dart';

@freezed
class UserDetails with _$UserDetails {
  const factory UserDetails({
    required int id,
    required String fName,
    required String lName,
    required int age,
    required String nationality,
    required String birthYear,
  }) = _UserDetails;

  factory UserDetails.fromJson(Map<String, dynamic> json) =>
      _$UserDetailsFromJson(json);
}
