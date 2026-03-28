import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../view_models/profile_view_model.dart';
import 'widgets/profile_header.dart';
import 'widgets/info_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ProfileViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          final user = viewModel.user;
          
          return SingleChildScrollView(
            child: Column(
              children: [
                ProfileHeader(
                  name: user.name,
                  designation: user.designation,
                  imageUrl: user.profileImageUrl,
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "About Me",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.electricBlue.withOpacity(0.1)),
                        ),
                        child: Text(
                          user.bio,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            height: 1.6,
                            color: AppColors.textPrimary.withOpacity(0.8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Contact Details",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      InfoCard(
                        icon: Icons.email_outlined,
                        label: "Email Address",
                        value: user.email,
                      ),
                      InfoCard(
                        icon: Icons.phone_android_outlined,
                        label: "Phone Number",
                        value: user.phone,
                      ),
                      InfoCard(
                        icon: Icons.location_on_outlined,
                        label: "Location",
                        value: user.location,
                      ),
                      const SizedBox(height: 100), // Space for FAB
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: AppColors.fabGradient,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.electricBlue.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () {},
          backgroundColor: Colors.transparent,
          elevation: 0,
          label: const Text(
            "Edit Profile",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          icon: const Icon(Icons.edit, color: Colors.white),
        ),
      ),
    );
  }
}
