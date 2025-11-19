import 'package:flutter/material.dart';
import 'package:hellobajar/providers/auth_provider.dart';
import 'package:hellobajar/providers/userprofile_provider.dart';
// import 'package:hellobajar/theme/app_text_styles.dart';
import 'package:hellobajar/widgets/loading_view.dart';
import 'package:hellobajar/widgets/login_required_view.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _requestedProfile = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = context.read<AuthProvider>();
    if (auth.isAuthenticated && !_requestedProfile) {
      _requestedProfile = true;
      context.read<UserProfileProvider>().loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProfileProvider, AuthProvider>(
      builder: (context, userProfile, auth, _) {
        // Not authenticated
        if (!auth.isAuthenticated) {
          return LoginRequiredView(
            title: 'View Your Profile',
            message: 'Sign in to view and manage your profile information.',
            buttonText: 'Login to Profile',
            icon: Icons.person_outline,
            onLoginPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (_) => false,
            ),
          );
        }

        // Loading
        if (userProfile.loading) {
          return const Scaffold(body: LoadingView());
        }

        // No profile
        final user = userProfile.profile ?? auth.user;
        if (user == null) {
          return Scaffold(
            body: Center(
              child: Text(
                'No profile found',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          );
        }

        // Profile loaded
        return Scaffold(
          appBar: AppBar(
            title: const Text('My Profile'),
            elevation: 0,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Profile Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue[200]!, width: 0.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${user.firstName} ${user.lastName}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user.email,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    if (user.phone != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        user.phone!,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              _buildProfileButton(
                context,
                icon: Icons.edit_outlined,
                label: 'Edit Profile',
                onPressed: () => Navigator.pushNamed(context, '/edit-profile'),
              ),
              const SizedBox(height: 12),
              _buildProfileButton(
                context,
                icon: Icons.shopping_bag_outlined,
                label: 'My Orders',
                onPressed: () => Navigator.pushNamed(context, '/orders'),
              ),
              const SizedBox(height: 12),
              _buildProfileButton(
                context,
                icon: Icons.lock_outline,
                label: 'Change Password',
                onPressed: () => Navigator.pushNamed(context, '/change-password'),
              ),
              const SizedBox(height: 24),
              _buildLogoutButton(context, auth),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          backgroundColor: Colors.white,
          foregroundColor: Colors.blue[600],
          side: BorderSide(color: Colors.blue[200]!, width: 0.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, AuthProvider auth) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () async {
          await auth.logout();
          if (!mounted) return;
          Navigator.pushNamedAndRemoveUntil(context, '/mainshellscreen', (_) => false);
        },
        icon: const Icon(Icons.logout),
        label: const Text('Logout'),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          backgroundColor: Colors.red[50],
          foregroundColor: Colors.red[600],
          side: BorderSide(color: Colors.red[200]!, width: 0.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}