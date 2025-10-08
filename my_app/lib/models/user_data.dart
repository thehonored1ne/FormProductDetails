// Defines an immutable data model class to hold user information, including a factory constructor for creating instances and a method to convert the data to a map for display or serialization.
class UserData {
  final String name;
  final String email;
  final String phone;
  final String gender;

  UserData({
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
  });

  factory UserData.fromController({
    required String name,
    required String email,
    required String phone,
    required String gender,
  }) {
    return UserData(
      name: name,
      email: email,
      phone: phone,
      gender: gender,
    );
  }


  Map<String, String> toMap() {
    return {
      'Name' : name,
      'Email' : email,
      'Phone' : phone,
      'Gender' : gender,
    };
  }


}