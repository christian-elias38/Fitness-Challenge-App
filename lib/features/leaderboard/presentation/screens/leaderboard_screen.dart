import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_cubit.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  String _selectedTab = 'All'; // 'All', 'Friends', 'You'

  static const List<_LeaderboardUser> _users = [
    _LeaderboardUser(
      rank: 1,
      name: 'Sarah Ahmed',
      points: 1545,
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=200',
      isCurrentUser: false,
    ),
    _LeaderboardUser(
      rank: 2,
      name: 'Mark Wilson',
      points: 1180,
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=200',
      isCurrentUser: false,
    ),
    _LeaderboardUser(
      rank: 3,
      name: 'You (Kris)',
      points: 1135,
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=200',
      isCurrentUser: true,
    ),
    _LeaderboardUser(
      rank: 4,
      name: 'Lina Petrov',
      points: 1080,
      avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=200',
      isCurrentUser: false,
    ),
    _LeaderboardUser(
      rank: 5,
      name: 'Daniel Kim',
      points: 920,
      avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=200',
      isCurrentUser: false,
    ),
    _LeaderboardUser(
      rank: 6,
      name: 'Amina Yusuf',
      points: 905,
      avatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=200',
      isCurrentUser: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    final isDark = themeCubit.isDark;

    List<_LeaderboardUser> displayed = _users;
    if (_selectedTab == 'Friends') {
      displayed = _users.take(4).toList();
    } else if (_selectedTab == 'You') {
      displayed = _users.where((u) => u.isCurrentUser).toList();
    }

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Leaderboard',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: isDark ? Colors.white : AppColors.lightTextPrimary,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Tabs: [All] [Friends] [You]
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Row(
                  children: ['All', 'Friends', 'You'].map((tab) {
                    final isSelected = _selectedTab == tab;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedTab = tab),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryNeon : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            tab,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                              color: isSelected
                                  ? Colors.black
                                  : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Leaderboard List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: displayed.length,
                itemBuilder: (context, index) {
                  final user = displayed[index];
                  return _buildLeaderboardCard(user, isDark);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardCard(_LeaderboardUser user, bool isDark) {
    final isMe = user.isCurrentUser;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isMe
            ? (isDark
                ? AppColors.primaryNeon.withValues(alpha: 0.12)
                : AppColors.primaryNeon.withValues(alpha: 0.2))
            : (isDark ? AppColors.darkCard : Colors.white),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isMe
              ? AppColors.primaryNeon
              : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
          width: isMe ? 1.8 : 1.2,
        ),
        boxShadow: isMe
            ? [
                BoxShadow(
                  color: AppColors.primaryNeon.withValues(alpha: 0.25),
                  blurRadius: 14,
                  offset: const Offset(0, 3),
                ),
              ]
            : [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.2)
                      : Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: Row(
        children: [
          // Rank Badge / Number
          SizedBox(
            width: 28,
            child: _buildRankBadge(user.rank),
          ),
          const SizedBox(width: 12),

          // Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isMe ? AppColors.primaryNeon : Colors.transparent,
                width: 2,
              ),
              image: DecorationImage(
                image: NetworkImage(user.avatarUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // User Name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: isMe ? FontWeight.w800 : FontWeight.w700,
                    color: isMe
                        ? (isDark ? AppColors.primaryNeon : AppColors.lightTextPrimary)
                        : (isDark ? Colors.white : AppColors.lightTextPrimary),
                  ),
                ),
              ],
            ),
          ),

          // Points
          Text(
            '${user.points} pts',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isMe
                  ? AppColors.primaryNeon
                  : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRankBadge(int rank) {
    if (rank == 1) {
      return const Icon(Icons.emoji_events_rounded, color: AppColors.gold, size: 22);
    } else if (rank == 2) {
      return const Icon(Icons.military_tech_rounded, color: AppColors.silver, size: 22);
    } else if (rank == 3) {
      return const Icon(Icons.military_tech_rounded, color: AppColors.bronze, size: 22);
    }
    return Text(
      '$rank',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.darkTextMuted,
      ),
      textAlign: TextAlign.center,
    );
  }
}

class _LeaderboardUser {
  final int rank;
  final String name;
  final int points;
  final String avatarUrl;
  final bool isCurrentUser;

  const _LeaderboardUser({
    required this.rank,
    required this.name,
    required this.points,
    required this.avatarUrl,
    required this.isCurrentUser,
  });
}
