import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final int savedCount;

  const ProfileScreen({super.key, required this.savedCount});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _spoilersHidden = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text('WatchLog Kullanıcısı'),
          subtitle: Text('Aşama 1 Arayüz Prototipi'),
        ),
        const Divider(),
        ListTile(
          title: const Text('İzleme Listesindeki İçerik'),
          trailing: Text('${widget.savedCount}'),
        ),
        SwitchListTile(
          title: const Text('Spoiler Uyarılarını Gizle'),
          value: _spoilersHidden,
          onChanged: (value) => setState(() => _spoilersHidden = value),
        ),
      ],
    );
  }
}