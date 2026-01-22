import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/notification_service.dart';
import 'forgot_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isAvatarHovered = false;

  void _signOut() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.surfaceColor,
          title: Text(
            'Sign Out',
            style: GoogleFonts.manrope(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textColor,
            ),
          ),
          content: Text(
            'Are you sure you want to sign out?',
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppTheme.accentColor,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textColor,
                ),
              ),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context); // Close dialog immediately
                try {
                  await Supabase.instance.client.auth.signOut();
                } catch (e) {
                  if (mounted) {
                     ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e')),
                     );
                  }
                }
              },
              child: Text(
                'Sign Out',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildProfileHeader(),
                const SizedBox(height: 32),
                _buildMyCollectionsSection(),
                const SizedBox(height: 40),
                _buildAppSettingsSection(),
                const SizedBox(height: 40),
                _buildFooterActions(),
                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      pinned: true,
      floating: false,
      elevation: 0,
      backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.85),
      centerTitle: true,
      title: Text(
        'USER PROFILE',
        style: GoogleFonts.manrope(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.25,
          color: AppTheme.accentColor,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: GestureDetector(
            onTap: () {
              debugPrint('Settings pressed');
            },
            child: Icon(
              Icons.settings,
              color: AppTheme.accentColor,
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 24),
          _buildAvatarWithBadge(),
          const SizedBox(height: 24),
          Text(
            'Julian Thorne',
            style: GoogleFonts.manrope(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppTheme.textColor,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              '"The soul is dyed the color of its thoughts."',
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerif(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.italic,
                color: AppTheme.accentColor,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildStatsRow(),
        ],
      ),
    );
  }

  Widget _buildAvatarWithBadge() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        MouseRegion(
          onEnter: (_) => setState(() => _isAvatarHovered = true),
          onExit: (_) => setState(() => _isAvatarHovered = false),
          child: AnimatedOpacity(
            opacity: _isAvatarHovered ? 0.8 : 1.0,
            duration: const Duration(milliseconds: 300),
            child: Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppTheme.surfaceColor,
                  width: 2,
                ),
                color: AppTheme.surfaceColor,
              ),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBmXxuA069mhG57QTJD0CTNRq8dw5ew4vtyoGqlzwjA2sD-Zjtk2ZG8KDvVIlIbAWN8aanCPVToBYOOH3DZ3SkHS_beo0VzKKQFM5ernDKnqa_I2hiKMMFgK9LfIsLz_kD23iPkPxGiowtMWN2y0ipl1UD0UNzHt_enZLX055FdsQ-bG0osIZ5M4GakCeC4gcnxjlG7C-zb54oOo9zza_rafFYOMnbh-iY2YTaZK7wBbTqjQPtMdOfvFmkzsLe8Hj9rzWfNgsO85Fw',
                    ),
                    fit: BoxFit.cover,
                  ),
                  color: Colors.grey[800],
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.accentColor,
            border: Border.all(
              color: AppTheme.primaryColor,
              width: 3,
            ),
          ),
          child: Icon(
            Icons.star,
            color: AppTheme.primaryColor,
            size: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildStatItem('1.2k', 'Quotes Saved'),
        Container(
          width: 1,
          height: 40,
          color: AppTheme.surfaceColor.withValues(alpha: 0.5),
        ),
        _buildStatItem('14', 'Collections'),
        Container(
          width: 1,
          height: 40,
          color: AppTheme.surfaceColor.withValues(alpha: 0.5),
        ),
        _buildStatItem('52', 'Day Streak'),
      ],
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.manrope(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 8,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
            color: AppTheme.accentColor,
          ),
        ),
      ],
    );
  }

  Widget _buildMyCollectionsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'MY COLLECTIONS',
                style: GoogleFonts.manrope(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.15,
                  color: AppTheme.accentColor,
                ),
              ),
              GestureDetector(
                onTap: () {
                  debugPrint('View All Collections pressed');
                },
                child: Text(
                  'VIEW ALL',
                  style: GoogleFonts.manrope(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.1,
                    color: AppTheme.accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildCollectionCard(
                'Stoic Wisdom',
                '342 Quotes',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuC_0TXFpkmaG7e8OyfaNCV1LI7Dfyy2BnMre5cabDbl8rkfJZM7oi_jpM_xvM-i_BaeDPtm4JH3zFRxECAw3yBX8iwWkW8gu2gcpIlGDT62nQBjnLgCaZDON838g8-kl8jdBlc5jKJv_sJUCds4eR7gnlFElN8v67jVmOgMOWwXKuWlCFtD1WkT8bncTrtmM-mxQqeXdx_AMMyUVRFQrRbuOYIMZW2Y6gyK8Pfgp0u8FBOwVxH3IfzmkWGe7jZSsaFyCstSvHKBt4g',
              ),
              _buildCollectionCard(
                'Dark Academia',
                '128 Quotes',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuChQ-pKjeXWnOIpLBgnLLqGJi1bTnW3eSGyQpQUQ-fOItB-DC2FtmFv2OU9S2TSITOUASL5dq7hcoyKnDr7lGVxPXJGE_gwtdTy_DLsnQVrFdrOfJBboWhkRTsgqhwHlbWz3i6HoJfW7XyxNlk_gCJUisb7U3f9oad1U-xzmami07a1TqeGjRbZ1YZ5eP9Ao4ykUsZsHBloHwrM-NCvUzm8LVKyw4bQlT7WJd84MyDzjQ4frq0jN0GcFMcUHXZIm2N5z0C4KrE_TqA',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCollectionCard(String title, String count, String imageUrl) {
    return GestureDetector(
      onTap: () {
        debugPrint('Collection "$title" tapped');
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.surfaceColor,
          ),
          color: AppTheme.surfaceColor,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha: 0.6),
                    BlendMode.darken,
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.9),
                    Colors.black.withValues(alpha: 0.3),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    count,
                    style: GoogleFonts.manrope(
                      fontSize: 9,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.1,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppSettingsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'APP SETTINGS',
            style: GoogleFonts.manrope(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.15,
              color: AppTheme.accentColor,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.surfaceColor.withValues(alpha: 0.5),
              ),
            ),
            child: Column(
              children: [
                _buildSettingItem(
                  Icons.palette,
                  'Appearance',
                  'Midnight',
                  true,
                ),
                _buildSettingDivider(),
                GestureDetector(
                  onTap: () async {
                    await NotificationService.showInstantNotification();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Test notification sent! check your status bar.')),
                    );
                  },
                  child: _buildSettingItem(
                    Icons.notifications,
                    'Daily Reminders (Tap to Test)',
                    'On',
                    true,
                    isGold: true,
                  ),
                ),
                _buildSettingDivider(),
                _buildSettingItem(
                  Icons.cloud,
                  'Backup & Sync',
                  null,
                  true,
                ),
                _buildSettingDivider(),
                _buildSettingItem(
                  Icons.verified_user,
                  'Privacy',
                  null,
                  true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
      IconData icon,
      String title,
      String? value,
      bool showChevron, {
        bool isGold = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppTheme.accentColor,
                size: 20,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textColor,
                ),
              ),
            ],
          ),
          if (value != null)
            Row(
              children: [
                Text(
                  value,
                  style: GoogleFonts.manrope(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.05,
                    color: isGold
                        ? AppTheme.accentColor
                        : AppTheme.accentColor,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          if (showChevron)
            Icon(
              Icons.chevron_right,
              color: AppTheme.accentColor,
              size: 18,
            ),
        ],
      ),
    );
  }

  Widget _buildSettingDivider() {
    return Divider(
      color: AppTheme.surfaceColor.withValues(alpha: 0.5),
      height: 1,
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildFooterActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                debugPrint('Upgrade to Pro pressed');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'UPGRADE TO PRO',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.1,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: _signOut,
            child: Text(
              'SIGN OUT',
              style: GoogleFonts.manrope(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
                color: AppTheme.accentColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'VERSION 2.4.0',
            style: GoogleFonts.manrope(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
              color: AppTheme.surfaceColor,
            ),
          ),
        ],
      ),
    );
  }
}
