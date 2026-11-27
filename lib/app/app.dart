import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../features/pantau/screens/pantau_screen.dart';
import '../features/riwayat/screens/riwayat_screen.dart';
import '../features/perangkat/screens/perangkat_screen.dart';
import '../features/pengaturan/screens/pengaturan_screen.dart';

class NafasKuApp extends ConsumerWidget {
  const NafasKuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'NafasKu',
      theme: AppTheme.lightTheme(),
      home: const _HomeShell(),
    );
  }
}

/// Bottom navigation 4 tab: Pantau, Riwayat, Perangkat, Pengaturan.
/// Pada desktop lebar dibatasi maksimal 430 px di tengah supaya mirip ponsel.
class _HomeShell extends ConsumerStatefulWidget {
  const _HomeShell();

  @override
  ConsumerState<_HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<_HomeShell> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    PantauScreen(),
    RiwayatScreen(),
    PerangkatScreen(),
    PengaturanScreen(),
  ];

  static const List<String> _titles = [
    'Pantau',
    'Riwayat',
    'Perangkat',
    'Pengaturan',
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;

    return Scaffold(
      appBar: _selectedIndex == 0
          ? null
          : AppBar(
              title: Text(_titles[_selectedIndex]),
              centerTitle: true,
            ),
      body: isDesktop
          ? Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: _screens[_selectedIndex],
              ),
            )
          : _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Pantau',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          NavigationDestination(
            icon: Icon(Icons.devices_outlined),
            selectedIcon: Icon(Icons.devices),
            label: 'Perangkat',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Pengaturan',
          ),
        ],
      ),
    );
  }
}
