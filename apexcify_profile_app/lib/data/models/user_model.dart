class UserModel {
  final String name;
  final String email;
  final String bio;
  final String designation;
  final String phone;
  final String location;
  final String profileImageUrl;

  UserModel({
    required this.name,
    required this.email,
    required this.bio,
    required this.designation,
    required this.phone,
    required this.location,
    required this.profileImageUrl,
  });

  // For future API/JSON parsing
  factory UserModel.initial() {
    return UserModel(
      name: "Saifullah Khan Tanoli",
      email: "saiftanoli269@gmail.com",
      bio: "I am a Flutter Developer from Pakistan who is doing internship at Apexcify technologys as a Flutter Developer .",
      designation: "Flutter Developer",
      phone: "+92 3051435996",
      location: "Karachi, Pakistan",
      profileImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9LDVABoKI0qT3bmrUFjClMny2qwobiArcfQ&s");
  }
}
