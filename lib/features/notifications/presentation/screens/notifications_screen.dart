import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_cubit.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_NotificationItem> _notifications = [
    _NotificationItem(
      id: '1',
      title: 'Sarah joined your challenge',
      time: '2m ago',
      isUnread: true,
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=150',
    ),
    _NotificationItem(
      id: '2',
      title: 'Your challenge is 50% complete!',
      time: '1h ago',
      isUnread: true,
      avatarUrl: 'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=150',
    ),
    _NotificationItem(
      id: '3',
      title: 'New achievement unlocked!',
      time: '1h ago',
      isUnread: true,
      iconData: Icons.emoji_events_rounded,
      iconColor: AppColors.gold,
    ),
    _NotificationItem(
      id: '4',
      title: 'Mark commented on your progress',
      time: '2h ago',
      isUnread: false,
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=150',
    ),
    _NotificationItem(
      id: '5',
      title: 'Reminder: Daily workout awaits you',
      time: '5h ago',
      isUnread: false,
      iconData: Icons.alarm_rounded,
      iconColor: AppColors.primaryNeon,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    final isDark = themeCubit.isDark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: isDark ? Colors.white : AppColors.lightTextPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                for (var n in _notifications) {
                  n.isUnread = false;
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read')),
              );
            },
            child: Text(
              'Mark all read',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryNeon,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          itemCount: _notifications.length,
          separatorBuilder: (_, __) => Divider(
            height: 1,
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
            indent: 64,
          ),
          itemBuilder: (context, index) {
            final item = _notifications[index];
            return _buildNotificationTile(item, isDark);
          },
        ),
      ),
    );
  }

  Widget _buildNotificationTile(_NotificationItem item, bool isDark) {
    return InkWell(
      onTap: () {
        setState(() => item.isUnread = false);
      },
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Row(
          children: [
            // Avatar or Icon
            if (item.avatarUrl != null)
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(item.avatarUrl!),
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (item.iconColor ?? AppColors.primaryNeon).withValues(alpha: 0.15),
                ),
                child: Icon(
                  item.iconData ?? Icons.notifications_rounded,
                  color: item.iconColor ?? AppColors.primaryNeon,
                  size: 22,
                ),
              ),
            const SizedBox(width: 14),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: item.isUnread ? FontWeight.w700 : FontWeight.w500,
                      color: isDark ? Colors.white : AppColors.lightTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.time,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
                    ),
                  ),
                ],
              ),
            ),

            // Red Unread Dot
            if (item.isUnread) ...[
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NotificationItem {
  final String id;
  final String title;
  final String time;
  bool isUnread;
  final String? avatarUrl;
  final IconData? iconData;
  final Color? iconColor;

  _NotificationItem({
    required this.id,
    required this.title,
    required this.time,
    required this.isUnread,
    this.avatarUrl,
    this.iconData,
    this.iconColor,
  });
}

