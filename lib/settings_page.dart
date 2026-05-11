import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import 'main.dart' show themeNotifier;


class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with TickerProviderStateMixin {
  bool _notifications = true;
  bool _emailAlerts = false;
  bool _sounds = true;
  bool _vibration = true;
  bool _dataSaver = false;
  bool _biometric = true;
  bool _autoUpdate = true;
  double _textScale = 1.0;
  String _language = 'Bahasa Indonesia';

  late final AnimationController _bgController;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();
  }

  @override
  void dispose() {
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: _AnimatedMeshBackground(
              controller: _bgController,
              isDark: isDark,
              colorA: scheme.primary,
              colorB: scheme.secondary,
              colorC: scheme.tertiary,
            ),
          ),
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                _buildAppBar(context, isDark),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _ProfileCard(
                          onEdit: () => _showSnack('Edit profile tapped'),
                        ),
                        const SizedBox(height: 16),
                        _PremiumBanner(
                          onTap: () =>
                              _showSnack('Upgrade to Premium ✨'),
                        ),
                        const SizedBox(height: 28),
                        const _SectionTitle(
                          icon: Icons.palette_rounded,
                          label: 'Appearance',
                        ),
                        const SizedBox(height: 12),
                        const _AppearanceCard(),
                        const SizedBox(height: 12),
                        _GlassCard(
                          child: _SliderTile(
                            icon: Icons.text_fields_rounded,
                            color: const Color(0xFF00B4D8),
                            title: 'Text Size',
                            subtitle:
                                '${(_textScale * 100).toStringAsFixed(0)}% of default',
                            value: _textScale,
                            min: 0.8,
                            max: 1.4,
                            divisions: 6,
                            onChanged: (v) =>
                                setState(() => _textScale = v),
                          ),
                        ),
                        const SizedBox(height: 28),
                        const _SectionTitle(
                          icon: Icons.notifications_rounded,
                          label: 'Notifications',
                        ),
                        const SizedBox(height: 12),
                        _GlassCard(
                          child: Column(
                            children: [
                              _SwitchTile(
                                icon: Icons.notifications_active_rounded,
                                gradient: const [
                                  Color(0xFFFF6B6B),
                                  Color(0xFFFF8E53),
                                ],
                                title: 'Push Notifications',
                                subtitle: 'Receive alerts on your device',
                                value: _notifications,
                                onChanged: (v) =>
                                    setState(() => _notifications = v),
                              ),
                              const _Divider(),
                              _SwitchTile(
                                icon: Icons.mark_email_unread_rounded,
                                gradient: const [
                                  Color(0xFF4ECDC4),
                                  Color(0xFF44A08D),
                                ],
                                title: 'Email Alerts',
                                subtitle: 'Get weekly summary via email',
                                value: _emailAlerts,
                                onChanged: (v) =>
                                    setState(() => _emailAlerts = v),
                              ),
                              const _Divider(),
                              _SwitchTile(
                                icon: Icons.volume_up_rounded,
                                gradient: const [
                                  Color(0xFFFFB84D),
                                  Color(0xFFFF7E5F),
                                ],
                                title: 'Sounds',
                                subtitle: 'Play sound for notifications',
                                value: _sounds,
                                onChanged: (v) =>
                                    setState(() => _sounds = v),
                              ),
                              const _Divider(),
                              _SwitchTile(
                                icon: Icons.vibration_rounded,
                                gradient: const [
                                  Color(0xFF845EC2),
                                  Color(0xFFD65DB1),
                                ],
                                title: 'Vibration',
                                subtitle: 'Vibrate on notifications',
                                value: _vibration,
                                onChanged: (v) =>
                                    setState(() => _vibration = v),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        const _SectionTitle(
                          icon: Icons.shield_rounded,
                          label: 'Privacy & Security',
                        ),
                        const SizedBox(height: 12),
                        _GlassCard(
                          child: Column(
                            children: [
                              _SwitchTile(
                                icon: Icons.fingerprint_rounded,
                                gradient: const [
                                  Color(0xFF2EC4B6),
                                  Color(0xFF0F9E91),
                                ],
                                title: 'Biometric Login',
                                subtitle: 'Use Face ID or fingerprint',
                                value: _biometric,
                                onChanged: (v) =>
                                    setState(() => _biometric = v),
                              ),
                              const _Divider(),
                              _NavTile(
                                icon: Icons.lock_rounded,
                                gradient: const [
                                  Color(0xFF3D5AFE),
                                  Color(0xFF6C5CE7),
                                ],
                                title: 'Change Password',
                                subtitle: 'Last changed 2 months ago',
                                onTap: () => _showSnack('Change password'),
                              ),
                              const _Divider(),
                              _NavTile(
                                icon: Icons.privacy_tip_rounded,
                                gradient: const [
                                  Color(0xFFEF476F),
                                  Color(0xFFB5179E),
                                ],
                                title: 'Privacy Policy',
                                onTap: () =>
                                    _showSnack('Open privacy policy'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        const _SectionTitle(
                          icon: Icons.tune_rounded,
                          label: 'General',
                        ),
                        const SizedBox(height: 12),
                        _GlassCard(
                          child: Column(
                            children: [
                              _NavTile(
                                icon: Icons.language_rounded,
                                gradient: const [
                                  Color(0xFF00B894),
                                  Color(0xFF00CEC9),
                                ],
                                title: 'Language',
                                trailingText: _language,
                                onTap: _pickLanguage,
                              ),
                              const _Divider(),
                              _SwitchTile(
                                icon: Icons.data_saver_on_rounded,
                                gradient: const [
                                  Color(0xFFE17055),
                                  Color(0xFFD63031),
                                ],
                                title: 'Data Saver',
                                subtitle: 'Reduce mobile data usage',
                                value: _dataSaver,
                                onChanged: (v) =>
                                    setState(() => _dataSaver = v),
                              ),
                              const _Divider(),
                              _SwitchTile(
                                icon: Icons.system_update_rounded,
                                gradient: const [
                                  Color(0xFF0984E3),
                                  Color(0xFF6C5CE7),
                                ],
                                title: 'Auto Update',
                                subtitle: 'Keep app up to date automatically',
                                value: _autoUpdate,
                                onChanged: (v) =>
                                    setState(() => _autoUpdate = v),
                              ),
                              const _Divider(),
                              _NavTile(
                                icon: Icons.cleaning_services_rounded,
                                gradient: const [
                                  Color(0xFFFF7F50),
                                  Color(0xFFFF4757),
                                ],
                                title: 'Clear Cache',
                                subtitle: '128 MB used',
                                onTap: () => _showSnack('Cache cleared'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        const _SectionTitle(
                          icon: Icons.info_rounded,
                          label: 'About',
                        ),
                        const SizedBox(height: 12),
                        _GlassCard(
                          child: Column(
                            children: [
                              _NavTile(
                                icon: Icons.help_outline_rounded,
                                gradient: const [
                                  Color(0xFF6C5CE7),
                                  Color(0xFFA29BFE),
                                ],
                                title: 'Help & Support',
                                onTap: () => _showSnack('Open help center'),
                              ),
                              const _Divider(),
                              _NavTile(
                                icon: Icons.star_rounded,
                                gradient: const [
                                  Color(0xFFFDCB6E),
                                  Color(0xFFE17055),
                                ],
                                title: 'Rate the App',
                                onTap: () =>
                                    _showSnack('Opening store...'),
                              ),
                              const _Divider(),
                              _NavTile(
                                icon: Icons.info_outline_rounded,
                                gradient: const [
                                  Color(0xFF74B9FF),
                                  Color(0xFF0984E3),
                                ],
                                title: 'App Version',
                                trailingText: '1.0.0',
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        _LogoutButton(
                          onTap: () => _showSnack('Logged out'),
                        ),
                        const SizedBox(height: 20),
                        Center(
                          child: Text(
                            'Made with 💙 in Flutter',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, bool isDark) {
    return SliverAppBar(
      expandedHeight: 80,
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            color: Theme.of(context)
                .scaffoldBackgroundColor
                .withValues(alpha: 0.55),
          ),
        ),
      ),
      title: ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.tertiary,
          ],
        ).createShader(bounds),
        child: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 24,
            letterSpacing: -0.5,
            color: Colors.white,
          ),
        ),
      ),
      centerTitle: false,
      actions: [
        _CircleIconButton(
          icon: Icons.search_rounded,
          onTap: () => _showSnack('Search settings'),
        ),
        const SizedBox(width: 8),
        _CircleIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: () => _showSnack('Notifications'),
          showDot: true,
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
  }

  Future<void> _pickLanguage() async {
    final options = <String>[
      'Bahasa Indonesia',
      'English',
      'Español',
      '日本語',
      '中文',
    ];
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Row(
                    children: [
                      Text(
                        'Choose Language',
                        style: Theme.of(ctx)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
                RadioGroup<String>(
                  groupValue: _language,
                  onChanged: (val) => Navigator.pop(ctx, val),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final o in options)
                        RadioListTile<String>(
                          value: o,
                          title: Text(
                            o,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
    if (picked != null) setState(() => _language = picked);
  }
}


class _AnimatedMeshBackground extends StatelessWidget {
  const _AnimatedMeshBackground({
    required this.controller,
    required this.isDark,
    required this.colorA,
    required this.colorB,
    required this.colorC,
  });

  final AnimationController controller;
  final bool isDark;
  final Color colorA;
  final Color colorB;
  final Color colorC;

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = controller.value * 2 * math.pi;
        return Stack(
          children: [
            Container(color: bg),
            _blob(
              x: 0.15 + 0.08 * math.sin(t),
              y: 0.1 + 0.05 * math.cos(t * 1.2),
              color: colorA,
              size: 320,
              opacity: isDark ? 0.35 : 0.45,
            ),
            _blob(
              x: 0.85 + 0.1 * math.cos(t * 0.9),
              y: 0.25 + 0.05 * math.sin(t),
              color: colorB,
              size: 280,
              opacity: isDark ? 0.30 : 0.38,
            ),
            _blob(
              x: 0.5 + 0.1 * math.cos(t * 1.3),
              y: 0.85 + 0.05 * math.sin(t * 0.8),
              color: colorC,
              size: 360,
              opacity: isDark ? 0.28 : 0.35,
            ),
          ],
        );
      },
    );
  }

  Widget _blob({
    required double x,
    required double y,
    required Color color,
    required double size,
    required double opacity,
  }) {
    return Align(
      alignment: Alignment(x * 2 - 1, y * 2 - 1),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: opacity),
              color.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}


class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.onEdit});
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.primary,
            Color.lerp(scheme.primary, scheme.tertiary, 0.5)!,
            scheme.secondary,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.4),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles.
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            right: 40,
            bottom: -20,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withValues(alpha: 0.95),
                          Colors.white.withValues(alpha: 0.7),
                        ],
                      ),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.6),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: ShaderMask(
                        shaderCallback: (b) => LinearGradient(
                          colors: [
                            scheme.primary,
                            scheme.secondary,
                          ],
                        ).createShader(b),
                        child: const Text(
                          'FK',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                'Faik Irkham',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              Icons.verified_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          'faikirkham@example.com',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Material(
                    color: Colors.white.withValues(alpha: 0.22),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onEdit,
                      child: const Padding(
                        padding: EdgeInsets.all(10),
                        child: Icon(Icons.edit_rounded,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: const Row(
                  children: [
                    _ProfileStat(value: '248', label: 'Projects'),
                    _VStatDivider(),
                    _ProfileStat(value: '12.4K', label: 'Followers'),
                    _VStatDivider(),
                    _ProfileStat(value: 'Pro', label: 'Plan'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _VStatDivider extends StatelessWidget {
  const _VStatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      color: Colors.white.withValues(alpha: 0.25),
    );
  }
}

class _PremiumBanner extends StatelessWidget {
  const _PremiumBanner({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFD76E),
                Color(0xFFFF9A44),
                Color(0xFFFF5A7A),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF9A44).withValues(alpha: 0.35),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Unlock Premium',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Exclusive features & zero ads',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Upgrade',
                  style: TextStyle(
                    color: Color(0xFFFF5A7A),
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppearanceCard extends StatelessWidget {
  const _AppearanceCard();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return _GlassCard(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _GradientIconBadge(
                      icon: mode == ThemeMode.dark
                          ? Icons.dark_mode_rounded
                          : mode == ThemeMode.light
                              ? Icons.light_mode_rounded
                              : Icons.brightness_auto_rounded,
                      gradient: const [
                        Color(0xFF5B6BF4),
                        Color(0xFF8E6BF4),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Theme',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 2),
                          AnimatedSwitcher(
                            duration:
                                const Duration(milliseconds: 250),
                            child: Text(
                              _labelFor(mode),
                              key: ValueKey(mode),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.65),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _ThemeSwitcher(
                  mode: mode,
                  onChanged: (m) => themeNotifier.value = m,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _labelFor(ThemeMode m) {
    switch (m) {
      case ThemeMode.light:
        return 'Light mode is active';
      case ThemeMode.dark:
        return 'Dark mode is active';
      case ThemeMode.system:
        return 'Follows your device setting';
    }
  }
}

class _ThemeSwitcher extends StatelessWidget {
  const _ThemeSwitcher({required this.mode, required this.onChanged});

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onChanged;

  static const _modes = [ThemeMode.light, ThemeMode.dark, ThemeMode.system];
  static const _icons = [
    Icons.light_mode_rounded,
    Icons.dark_mode_rounded,
    Icons.brightness_auto_rounded,
  ];
  static const _labels = ['Light', 'Dark', 'Auto'];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final selectedIndex = _modes.indexOf(mode);

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = constraints.maxWidth / _modes.length;
        return Container(
          height: 52,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: scheme.onSurface.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                left: itemWidth * selectedIndex,
                top: 0,
                bottom: 0,
                width: itemWidth,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        scheme.primary,
                        scheme.secondary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: scheme.primary.withValues(alpha: 0.35),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned.fill(
                child: Row(
                  children: List.generate(_modes.length, (i) {
                    final selected = i == selectedIndex;
                    return Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => onChanged(_modes[i]),
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 220),
                            style: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : scheme.onSurface
                                      .withValues(alpha: 0.7),
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  _icons[i],
                                  size: 18,
                                  color: selected
                                      ? Colors.white
                                      : scheme.onSurface
                                          .withValues(alpha: 0.7),
                                ),
                                const SizedBox(width: 6),
                                Text(_labels[i]),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = Theme.of(context).colorScheme.surface;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: surface.withValues(alpha: isDark ? 0.55 : 0.70),
            border: Border.all(
              color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.55),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.06),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (b) => LinearGradient(
              colors: [scheme.primary, scheme.tertiary],
            ).createShader(b),
            child: Icon(icon, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: scheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _GradientIconBadge extends StatelessWidget {
  const _GradientIconBadge({required this.icon, required this.gradient});
  final IconData icon;
  final List<Color> gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: gradient.last.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: 22),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.gradient,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final List<Color> gradient;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
        child: Row(
          children: [
            _GradientIconBadge(icon: icon, gradient: gradient),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.6),
                          ),
                    ),
                  ],
                ],
              ),
            ),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.gradient,
    required this.title,
    this.subtitle,
    this.trailingText,
    required this.onTap,
  });

  final IconData icon;
  final List<Color> gradient;
  final String title;
  final String? subtitle;
  final String? trailingText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Row(
          children: [
            _GradientIconBadge(icon: icon, gradient: gradient),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            color: scheme.onSurface
                                .withValues(alpha: 0.6),
                          ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailingText != null)
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: Text(
                  trailingText!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurface.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.onSurface.withValues(alpha: 0.06),
              ),
              child: Icon(
                Icons.chevron_right_rounded,
                color: scheme.onSurface.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliderTile extends StatelessWidget {
  const _SliderTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _GradientIconBadge(
                icon: icon,
                gradient: [color, Color.lerp(color, Colors.black, 0.2)!],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            color: scheme.onSurface
                                .withValues(alpha: 0.6),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              thumbShape:
                  const RoundSliderThumbShape(enabledThumbRadius: 10),
              overlayShape:
                  const RoundSliderOverlayShape(overlayRadius: 18),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              label: '${(value * 100).toStringAsFixed(0)}%',
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(
        height: 1,
        thickness: 1,
        color: Theme.of(context)
            .colorScheme
            .outlineVariant
            .withValues(alpha: 0.35),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF6B6B),
            Color(0xFFFF4757),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF4757).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout_rounded, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  'Log Out',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.showDot = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.onSurface.withValues(alpha: 0.08),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Stack(
            children: [
              Center(
                child: Icon(icon,
                    size: 20,
                    color: scheme.onSurface.withValues(alpha: 0.85)),
              ),
              if (showDot)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF4757),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
