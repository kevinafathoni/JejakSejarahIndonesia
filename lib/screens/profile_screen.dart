import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/theme_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/profile_info_item.dart';
import 'sign_in_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _editName(AuthProvider auth) async {
    final newName = await showDialog<String>(
      context: context,
      builder: (context) => _EditNameDialog(initial: auth.fullName),
    );
    if (newName != null && newName.trim().isNotEmpty) {
      await auth.updateFullName(newName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    // watch: tampilan ikut berubah saat provider memanggil notifyListeners()
    final auth = context.watch<AuthProvider>();
    final favoriteCount = context.watch<FavoriteProvider>().count;
    final isDark = context.watch<ThemeProvider>().isDark;

    return Scaffold(
      body: Stack(
        children: [
          // Latar coklat di belakang
          Container(
            height: 200,
            width: double.infinity,
            color: AppColors.brownDark,
          ),
          // Tombol ganti tema gelap/terang

          // Isi layar di depan
          SingleChildScrollView(
            child: Column(
              children: [
                // ProfileHeader (foto profil)
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 200 - 50),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.brownLight,
                              width: 3,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'lib/images/placeholder_image.png',
                            ),
                          ),
                        ),
                        if (auth.isSignedIn)
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.camera_alt,
                              color: AppColors.brownDark,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      // ProfileInfo (info pengguna)
                      ProfileInfoItem(
                        icon: Icons.lock,
                        label: 'Pengguna',
                        value: auth.username,
                        iconColor: Colors.amber,
                      ),
                      const SizedBox(height: 4),
                      Divider(color: cs.secondary.withAlpha(90)),
                      const SizedBox(height: 4),
                      ProfileInfoItem(
                        icon: Icons.person,
                        label: 'Nama',
                        value: auth.fullName,
                        showEditIcon: auth.isSignedIn,
                        onEditPressed: () => _editName(auth),
                        iconColor: Colors.blue,
                      ),
                      const SizedBox(height: 4),
                      Divider(color: cs.secondary.withAlpha(90)),
                      const SizedBox(height: 4),
                      ProfileInfoItem(
                        icon: Icons.favorite,
                        label: 'Favorit',
                        value: favoriteCount > 0 ? '$favoriteCount' : '',
                        iconColor: Colors.red,
                      ),

                      // ProfileActions (tombol sign in/out)
                      const SizedBox(height: 4),
                      Divider(color: cs.secondary.withAlpha(90)),
                      const SizedBox(height: 20),
                      auth.isSignedIn
                          ? TextButton(
                              onPressed: () {
                                // read: aksi, bukan untuk menampilkan
                                context.read<AuthProvider>().signOut();
                                // Latihan mandiri 3: favorit ikut dikosongkan
                                context.read<FavoriteProvider>().clearAll();
                              },
                              child: const Text('Sign Out'),
                            )
                          : TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SignInScreen(),
                                  ),
                                );
                              },
                              child: const Text('Sign In'),
                            ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Tombol ganti tema gelap/terang
          Positioned(
            top: 40,
            right: 8,
            child: IconButton(
              onPressed: () => context.read<ThemeProvider>().toggle(),
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditNameDialog extends StatefulWidget {
  final String initial;
  const _EditNameDialog({required this.initial});

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ubah Nama'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Nama'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
