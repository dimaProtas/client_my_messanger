import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'profile_bloc.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileLoaded) {
            final profile = state.profile;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    child: Icon(Icons.person, size: 50),
                  ),
                  const SizedBox(height: 20),
                  ListTile(
                    title: const Text('Username'),
                    subtitle: Text(profile.username),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => context.push('/profile/edit'),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Phone Number'),
                    subtitle: Text(profile.phoneNumber),
                  ),
                ],
              ),
            );
          } else if (state is ProfileError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Loading profile...'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<ProfileBloc>().add(FetchProfile()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
