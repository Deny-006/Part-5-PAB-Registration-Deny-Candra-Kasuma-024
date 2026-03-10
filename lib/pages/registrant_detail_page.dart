import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/registration_provider.dart';

class RegistrantDetailPage extends StatelessWidget {
  const RegistrantDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)!.settings.arguments as String;
    final registrant = context.read<RegistrationProvider>().getById(id);

    if (registrant == null) {
      return const Scaffold(body: Center(child: Text("Data tidak ditemukan")));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Detail Peserta")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.indigo.shade100,
              child: Text(
                registrant.name[0],
                style: const TextStyle(fontSize: 40, color: Colors.indigo),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              registrant.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.email),
                title: Text(registrant.email),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.school),
                title: Text(registrant.programStudi),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(registrant.gender),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.cake),
                title: Text(
                  "${registrant.formattedDateOfBirth} (${registrant.age} tahun)",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
