import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'contacts_bloc.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: BlocBuilder<ContactsBloc, ContactsState>(
        builder: (context, state) {
          if (state is ContactsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ContactsLoaded) {
            if (state.contacts.isEmpty) {
              return const Center(child: Text('No contacts found'));
            }
            return ListView.builder(
              itemCount: state.contacts.length,
              itemBuilder: (context, index) {
                final contact = state.contacts[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(contact.username.isNotEmpty ? contact.username[0].toUpperCase() : '?'),
                  ),
                  title: Text(contact.username),
                  subtitle: Text(contact.phoneNumberMasked),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      context.read<ContactsBloc>().add(DeleteContact(contact.id));
                    },
                  ),
                  onTap: () => context.push('/private-chat/${contact.contactUserId}'),
                );
              },
            );
          } else if (state is ContactsError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Press the search icon to find users'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/search'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
