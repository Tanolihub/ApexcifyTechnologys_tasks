import 'package:flutter/material.dart';
import '../data/models/user_model.dart';

class ProfileViewModel extends ChangeNotifier {
  late UserModel _user;
  bool _isLoading = false;

  ProfileViewModel() {
    _fetchUserData();
  }

  UserModel get user => _user;
  bool get isLoading => _isLoading;

  void _fetchUserData() {
    _isLoading = true;
    // Mocking an API call
    _user = UserModel.initial();
    _isLoading = false;
    notifyListeners();
  }

  // Future logic for updating profile
  void updateBio(String newBio) {
    // _user = _user.copyWith(bio: newBio);
    notifyListeners();
  }
}
