class UpdateProfileRequestModel {
  const UpdateProfileRequestModel({
    required this.parentName,
    required this.childName,
    required this.childAge,
  });

  final String parentName;
  final String childName;
  final int childAge;

  Map<String, dynamic> toJson() => {
        'parentName': parentName,
        'childName': childName,
        'childAge': childAge,
      };
}