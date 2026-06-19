import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'contacts_bloc.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class UserSearchScreen extends StatelessWidget {
  const UserSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Users'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Enter phone number',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                // Clean phone number: keep only digits
                final cleanedPhone = value.replaceAll(RegExp(r'\D'), '');
                context.read<ContactsBloc>().add(SearchUsers(cleanedPhone));
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ContactsBloc, ContactsState>(
              builder: (context, state) {
                if (state is ContactsSearchLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ContactsSearchResultsLoaded) {
                  if (state.results.isEmpty) {
                    return const Center(child: Text('No users found'));
                  }
                  return ListView.builder(
                    itemCount: state.results.length,
                    itemBuilder: (context, index) {
                      final user = state.results[index];
                      return ListTile(
                      leading: CircleAvatar(
                        child: Text(user.username.isNotEmpty ? user.username[0].toUpperCase() : '?'),
                      ),
                        title: Text(user.username),
                        subtitle: Text(user.phoneNumberMasked),
                        trailing: IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            context.read<ContactsBloc>().add(AddContact(user.contactUserId));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('User added to contacts')),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else if (state is ContactsError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const Center(child: Text('Start typing to search...'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
