class UserModel {
  final int id;
  final String name;
  final String locationName;
  final String profileImage;
  final int minAmount;
  final int maxAmount;
  final List<String> documents;

  UserModel({
    required this.id,
    required this.name,
    required this.locationName,
    required this.profileImage,
    required this.minAmount,
    required this.maxAmount,
    required this.documents,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, {required String role}) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      locationName: "Hyderabad",
      profileImage: json['profileImage'],
      minAmount: json['roles'][role]['amountCanGive'] - 2000,
      maxAmount: json['roles'][role]['amountCanGive'],
      documents: List<String>.from(json['roles'][role]['documents'] ?? []),
    );
  }
}
