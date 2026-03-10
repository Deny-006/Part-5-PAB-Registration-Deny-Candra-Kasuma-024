import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/registration_provider.dart';

class RegistrantListPage extends StatelessWidget {
  const RegistrantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RegistrationProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Daftar Peserta (${provider.count})")),
      body: provider.registrants.isEmpty
          ? const Center(child: Text("Belum ada pendaftar"))
          : ListView.builder(
              itemCount: provider.registrants.length,
              itemBuilder: (context, index) {
                final registrant = provider.registrants[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo.shade100,
                      child: Text(
                        registrant.name[0],
                        style: const TextStyle(color: Colors.indigo),
                      ),
                    ),
                    title: Text(registrant.name),
                    subtitle: Text(registrant.email),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        "/detail",
                        arguments: registrant.id,
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
