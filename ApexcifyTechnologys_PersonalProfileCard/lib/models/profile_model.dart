class ProfileModel {
  final String name;
  final String profession;
  final String email;
  final String phone;
  final String linkedin;
  final String profileImagePath;

  ProfileModel({
    required this.name,
    required this.profession,
    required this.email,
    required this.phone,
    required this.linkedin,
    required this.profileImagePath,
  });

  // Factory constructor for mock data (Clean Architecture practice)
  factory ProfileModel.mock() {
    return ProfileModel(
      name: "Saifullah Khan Tanoli",
      profession: "Flutter Developer",
      email: "saiftanoli269@gmail.com",
      phone: "+92 3051435996",
      linkedin: "https://www.linkedin.com/in/saifullah-tanoli-272028311/",
      profileImagePath: "assets/images/pic.png",
    );
  }
}
