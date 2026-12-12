import 'package:flutter/material.dart';

import '../models/user.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatefulWidget {
  final User user;

  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Widget _infoCard(IconData icon, String text) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(text, style: const TextStyle(fontSize: 14)),
      ),
    );
  }

  Widget _header() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: 180,
          decoration: const BoxDecoration(
            color: AppColors.waveFront,
            borderRadius: BorderRadius.vertical(
              bottom: Radius.elliptical(220, 70),
            ),
          ),
        ),
        SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const BackButton(),
                  IconButton(
                    icon: const Icon(Icons.settings),
                    onPressed: () =>
                        showMessage(context, 'Settings are not available'),
                  ),
                ],
              ),
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 64,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage:
                          AssetImage('assets/images/profile.png'),
                    ),
                  ),
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: GestureDetector(
                      onTap: () => showMessage(
                          context, 'Editing the photo is not available'),
                      child: const CircleAvatar(
                        radius: 17,
                        backgroundColor: AppColors.primary,
                        child:
                            Icon(Icons.edit, size: 17, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                widget.user.name,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            _infoCard(Icons.mail_outline, widget.user.email),
            _infoCard(Icons.phone_outlined, widget.user.phone),
          ],
        ),
      ),
    );
  }
}
