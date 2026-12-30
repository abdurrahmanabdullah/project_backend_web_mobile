import 'package:flutter/material.dart';

class MenuConfig {
  static final List<MenuItem?> navigation = [];

  static final List<MenuItem?> adminNavigation = [
    MenuItem(
      label: 'Dashboard',
      route: '/admin/dashboard',
      icon: Icons.dashboard,
    )
  ];

  // 🔥 ADD: User navigation menu
  static final List<MenuItem?> userNavigation = [
    MenuItem(
      label: 'Dashboard',
      route: '/user/dashboard',
      icon: Icons.dashboard,
    )
  ];

  static final List<MenuItem?> drawer = [];

  static final List<MenuItem?> adminDrawer = [
    MenuItem(
      label: 'Dashboard',
      route: '/admin/dashboard',
      icon: Icons.dashboard,
    ),
    MenuItem(
      label: 'Laundry',
      route: '/laundry',
      icon: Icons.local_laundry_service,
    ),
    MenuItem(
      label: 'Notification',
      route: '/admin/notifications',
      icon: Icons.circle,
    ),
    MenuItem(
      label: 'Departments',
      route: '/admin/departments',
      icon: Icons.business,
    ),
    MenuItem(
      label: 'Designations',
      route: '/admin/designations',
      icon: Icons.badge,
    ),
    MenuItem(
      label: 'Daily Attendance',
      route: '/admin/attendances',
      icon: Icons.event,
    ),
    MenuItem(
      label: 'Late Application',
      route: '/admin/late-applications',
      icon: Icons.apps,
    ),
    MenuItem(
      label: 'Work Schedule',
      route: '/admin/work-schedules',
      icon: Icons.apps,
    ),
    MenuItem(
      label: 'Holidays',
      route: '/admin/holidays',
      icon: Icons.apps,
    ),
    MenuItem(
      label: 'Users',
      route: '/admin/users',
      icon: Icons.people,
    ),
    MenuItem(
      label: 'Settings',
      route: '/admin/settings',
      icon: Icons.settings,
    )
  ];

  // 🔥 ADD: User drawer menu
  static final List<MenuItem?> userDrawer = [
    MenuItem(
      label: 'Dashboard',
      route: '/user/dashboard',
      icon: Icons.dashboard,
    ),
    MenuItem(
      label: 'Laundry',
      route: '/laundry',
      icon: Icons.local_laundry_service,
    ),
    MenuItem(
      label: 'Notification',
      route: '/user/notifications',
      icon: Icons.circle,
    ),
    MenuItem(
      label: 'My Attendances',
      route: '/user/attendances',
      icon: Icons.business,
    ),
    MenuItem(
      label: 'My Late Applications',
      route: '/user/late-applications',
      icon: Icons.badge,
    ),
    MenuItem(
      label: 'Apply Late',
      route: '/user/apply-late',
      icon: Icons.event,
    ),
    MenuItem(
      label: 'Profile',
      route: '/user/profile',
      icon: Icons.person,
    )
  ];
}

class MenuItem {
  final String? label;
  final String? route;
  final IconData? icon;
  final List<MenuItem?>? children;

  const MenuItem({
    this.label,
    this.route,
    this.icon,
    this.children,
  });
}
