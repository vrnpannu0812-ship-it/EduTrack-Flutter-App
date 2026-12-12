
import 'package:flutter/material.dart';

void main() {
  runApp(const EduTrackApp());
}

// --------------------------------------------------
// APP
// --------------------------------------------------

class EduTrackApp extends StatelessWidget {
  const EduTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF315EAD),
          primary: const Color(0xFF315EAD),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F6FC),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4F6FC),
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE8EAF0)),
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// --------------------------------------------------
// DATA MODELS
// --------------------------------------------------

class Course {
  final String code;
  final String title;
  final String description;
  final String instructor;
  final Color color;
  final List<String> modules;
  final Set<int> completedModules;

  Course({
    required this.code,
    required this.title,
    required this.description,
    required this.instructor,
    required this.color,
    required this.modules,
    Set<int>? completedModules,
  }) : completedModules = completedModules ?? {};

  double get progress =>
      modules.isEmpty ? 0 : completedModules.length / modules.length;
}

class AttendanceRecord {
  final String course;
  final String date;
  final bool isPresent;

  AttendanceRecord({
    required this.course,
    required this.date,
    required this.isPresent,
  });
}

class AppNotification {
  final String title;
  final String message;
  final String date;
  final IconData icon;
  bool isRead;

  AppNotification({
    required this.title,
    required this.message,
    required this.date,
    required this.icon,
    this.isRead = false,
  });
}

// --------------------------------------------------
// MAIN SCREEN
// --------------------------------------------------

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  // Responsive screen measurement
  double get screenWidth => MediaQuery.sizeOf(context).width;

  bool get isSmallScreen => screenWidth < 600;

  double get horizontalPadding => isSmallScreen ? 16.0 : 24.0;

  String studentName = 'Alex Morgan';
  String studentEmail = 'alex.morgan@example.com';

  bool classNotifications = true;
  bool assignmentNotifications = true;

  late final List<Course> courses;
  late final List<AttendanceRecord> attendanceRecords;
  late final List<AppNotification> notifications;

  @override
  void initState() {
    super.initState();

    courses = [
      Course(
        code: 'ICT205',
        title: 'Mobile Application Development',
        description:
            'Learn to design and develop responsive mobile applications using Flutter and Dart.',
        instructor: 'Dr. Sarah Wilson',
        color: const Color(0xFF315EAD),
        modules: [
          'Introduction to Mobile Development',
          'Flutter Fundamentals',
          'Dart Programming',
          'User Interface Design',
          'Navigation and Routing',
          'Testing and Deployment',
        ],
        completedModules: {0, 1, 2},
      ),
      Course(
        code: 'ICT210',
        title: 'Database Systems',
        description:
            'Understand database design, SQL queries and data management.',
        instructor: 'Prof. James Brown',
        color: const Color(0xFF159B86),
        modules: [
          'Database Fundamentals',
          'Entity Relationship Modelling',
          'SQL Basics',
          'Database Normalisation',
          'Database Security',
        ],
        completedModules: {0, 1},
      ),
      Course(
        code: 'ICT215',
        title: 'User Experience Design',
        description:
            'Explore usability, interaction design, prototyping and accessibility.',
        instructor: 'Dr. Emily Taylor',
        color: const Color(0xFF8B60C9),
        modules: [
          'UX Design Principles',
          'User Research',
          'Wireframing',
          'Prototyping',
          'Usability Testing',
        ],
        completedModules: {0, 1, 2},
      ),
      Course(
        code: 'ICT220',
        title: 'Software Engineering',
        description:
            'Learn software development processes, requirements and testing.',
        instructor: 'Mr. Daniel Lee',
        color: const Color(0xFFE18B3C),
        modules: [
          'Software Development Life Cycle',
          'Requirements Analysis',
          'System Design',
          'Software Testing',
          'Project Management',
        ],
        completedModules: {0},
      ),
    ];

    attendanceRecords = [
      AttendanceRecord(
        course: 'ICT205',
        date: '02 Dec 2026',
        isPresent: true,
      ),
      AttendanceRecord(
        course: 'ICT210',
        date: '03 Dec 2026',
        isPresent: true,
      ),
      AttendanceRecord(
        course: 'ICT215',
        date: '06 Dec 2026',
        isPresent: false,
      ),
      AttendanceRecord(
        course: 'ICT220',
        date: '07 Dec 2026',
        isPresent: true,
      ),
      AttendanceRecord(
        course: 'ICT205',
        date: '08 Dec 2026',
        isPresent: true,
      ),
      AttendanceRecord(
        course: 'ICT210',
        date: '09 Dec 2026',
        isPresent: true,
      ),
      AttendanceRecord(
        course: 'ICT215',
        date: '11 Dec 2026',
        isPresent: false,
      ),
    ];

    notifications = [
      AppNotification(
        title: 'Assignment Reminder',
        message: 'Your mobile application project is approaching its deadline.',
        date: 'Today',
        icon: Icons.assignment_outlined,
      ),
      AppNotification(
        title: 'Upcoming Class',
        message: 'Database Systems class is scheduled for tomorrow.',
        date: 'Yesterday',
        icon: Icons.calendar_today_outlined,
      ),
      AppNotification(
        title: 'Course Announcement',
        message: 'New learning materials have been added to your course.',
        date: '10 Dec 2026',
        icon: Icons.campaign_outlined,
      ),
    ];
  }

  int get unreadCount =>
      notifications.where((notification) => !notification.isRead).length;

  double get attendancePercentage => 88;

  void editProfile() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return EditProfileDialog(
          currentName: studentName,
          currentEmail: studentEmail,
        );
      },
    );

    if (!mounted || result == null) return;

    setState(() {
      studentName = result['name']!;
      studentEmail = result['email']!;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification.isRead = true;
      }
    });
  }

  void openCourse(Course course) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CourseDetailsScreen(
          course: course,
          onModuleChanged: () {
            if (mounted) setState(() {});
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHomePage(),
      buildCoursesPage(),
      buildAttendancePage(),
      buildNotificationsPage(),
      buildProfilePage(),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {

        return Scaffold(
          body: SafeArea(
            child: IndexedStack(
              index: selectedIndex,
              children: pages,
            ),
          ),
          bottomNavigationBar: NavigationBar(
            height: 75,
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              const NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book),
                label: 'Courses',
              ),
              const NavigationDestination(
                icon: Icon(Icons.calendar_month_outlined),
                selectedIcon: Icon(Icons.calendar_month),
                label: 'Attendance',
              ),
              NavigationDestination(
                icon: unreadCount > 0
                    ? Badge(
                        label: Text('$unreadCount'),
                        child: const Icon(Icons.notifications_none),
                      )
                    : const Icon(Icons.notifications_none),
                selectedIcon: const Icon(Icons.notifications),
                label: 'Alerts',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }

  // ------------------------------------------------
  // COMMON PAGE CONTAINER
  // ------------------------------------------------

  Widget pageContainer({
    required String title,
    String? subtitle,
    required Widget child,
  }) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 20,
          ),
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF202938),
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),
            ],
            const SizedBox(height: 24),
            child,
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------
  // HOME PAGE
  // ------------------------------------------------

  Widget buildHomePage() {
    return pageContainer(
      title: 'Welcome, $studentName!',
      subtitle: 'Here is your academic overview.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF315EAD),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your learning journey',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                SizedBox(height: 8),
                Text(
                  'Keep learning. Keep growing.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Stay organised and make progress every day.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Academic Overview',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 600 ? 3 : 2;
              final itemWidth =
                  (constraints.maxWidth - (columns - 1) * 12) / columns;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: itemWidth,
                    child: statCard(
                      'Enrolled Courses',
                      '${courses.length}',
                      Icons.menu_book,
                      const Color(0xFF315EAD),
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: statCard(
                      'Attendance',
                      '${attendancePercentage.toInt()}%',
                      Icons.calendar_month,
                      const Color(0xFF1C9B65),
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: statCard(
                      'Notifications',
                      '$unreadCount',
                      Icons.notifications_active,
                      const Color(0xFFE18B3C),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 26),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Courses',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  setState(() => selectedIndex = 1);
                },
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...courses.take(2).map(
                (course) => courseCard(course),
              ),
          const SizedBox(height: 20),
          const Text(
            'Upcoming Class',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE7EDFC),
                child: Icon(Icons.event, color: Color(0xFF315EAD)),
              ),
              title: const Text(
                'Database Systems',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Tomorrow • 10:00 AM'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => openCourse(courses[1]),
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 27),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------
  // COURSES PAGE
  // ------------------------------------------------

  Widget buildCoursesPage() {
    return pageContainer(
      title: 'My Courses',
      subtitle: 'Explore your enrolled courses and learning progress.',
      child: Column(
        children: [
          ...courses.map((course) => courseCard(course)),
        ],
      ),
    );
  }

  Widget courseCard(Course course) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => openCourse(course),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: course.color.withValues(alpha: 0.12),
                    child: Icon(Icons.menu_book, color: course.color),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    fit: FlexFit.tight,
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.code,
                      style: TextStyle(
                      color: course.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                const SizedBox(height: 3),
              Text(
                course.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                ),
              ),
            ],
          ),
        ),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '${course.completedModules.length} of ${course.modules.length} modules completed',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 9),
              LinearProgressIndicator(
                value: course.progress,
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
                backgroundColor: const Color(0xFFE9ECF3),
                color: course.color,
              ),
              const SizedBox(height: 7),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${(course.progress * 100).round()}% completed',
                  style: TextStyle(
                    color: course.color,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------
  // ATTENDANCE PAGE
  // ------------------------------------------------

  Widget buildAttendancePage() {
    return AttendancePage(records: attendanceRecords);
  }

  // ------------------------------------------------
  // NOTIFICATIONS PAGE
  // ------------------------------------------------

  Widget buildNotificationsPage() {
    return pageContainer(
      title: 'Notifications',
      subtitle: '$unreadCount unread notifications',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextButton.icon(
            onPressed: markAllAsRead,
            icon: const Icon(Icons.done_all),
            label: const Text('Mark all as read'),
          ),
          const SizedBox(height: 12),
          ...notifications.map((notification) {
            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFE8EEFC),
                  child: Icon(
                    notification.icon,
                    color: const Color(0xFF315EAD),
                  ),
                ),
                title: Text(
                  notification.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notification.message),
                      const SizedBox(height: 7),
                      Text(
                        notification.date,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                trailing: notification.isRead
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : const Text(
                        'New',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                onTap: () {
                  setState(() {
                    notification.isRead = true;
                  });
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  // ------------------------------------------------
  // PROFILE PAGE
  // ------------------------------------------------

  Widget buildProfilePage() {
    return pageContainer(
      title: 'My Profile',
      subtitle: 'Manage your student information and settings.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundColor: Color(0xFFE7EDFC),
                    child: Icon(
                      Icons.person,
                      size: 55,
                      color: Color(0xFF315EAD),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    studentName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    studentEmail,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Bachelor of Information Technology',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  OutlinedButton.icon(
                    onPressed: editProfile,
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Profile'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Notification Preferences',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Class Notifications'),
                  subtitle: const Text('Receive class reminders'),
                  value: classNotifications,
                  onChanged: (value) {
                    setState(() => classNotifications = value);
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Assignment Notifications'),
                  subtitle: const Text('Receive assignment reminders'),
                  value: assignmentNotifications,
                  onChanged: (value) {
                    setState(() => assignmentNotifications = value);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Privacy & Information',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: const Padding(
              padding: EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.shield_outlined,
                      color: Color(0xFF315EAD), size: 28),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'This prototype uses fictional demonstration data. '
                      'A future production application should use secure '
                      'authentication, access controls and encrypted '
                      'communication to protect student information.',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'EduTrack • Student Learning Companion',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// ATTENDANCE PAGE
// --------------------------------------------------

class AttendancePage extends StatefulWidget {
  final List<AttendanceRecord> records;

  const AttendancePage({super.key, required this.records});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final filteredRecords = widget.records.where((record) {
      if (selectedFilter == 'Present') return record.isPresent;
      if (selectedFilter == 'Absent') return !record.isPresent;
      return true;
    }).toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width < 600 ? 16.0 : 24.0,
              vertical: 20,
          ),
          children: [
            const Text(
              'Attendance',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Track your class attendance and records.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    const Text(
                      'Overall Attendance',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 150,
                      width: 150,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const SizedBox(
                            height: 150,
                            width: 150,
                            child: CircularProgressIndicator(
                              value: 0.88,
                              strokeWidth: 12,
                              backgroundColor: Color(0xFFE8EAF0),
                              color: Color(0xFF4CAF50),
                            ),
                          ),
                          const Text(
                            '88%',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      '22 classes attended out of 25',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Attendance Records',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: ['All', 'Present', 'Absent'].map((filter) {
                return ChoiceChip(
                  label: Text(filter),
                  selected: selectedFilter == filter,
                  onSelected: (selected) {
                    setState(() => selectedFilter = filter);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            if (filteredRecords.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No attendance records found.'),
                ),
              ),
            ...filteredRecords.map((record) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Icon(
                    record.isPresent
                        ? Icons.check_circle
                        : Icons.cancel,
                    color: record.isPresent ? Colors.green : Colors.red,
                    size: 27,
                  ),
                  title: Text(
                    record.course,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(record.date),
                  trailing: Text(
                    record.isPresent ? 'Present' : 'Absent',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: record.isPresent ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// COURSE DETAILS SCREEN
// --------------------------------------------------

class CourseDetailsScreen extends StatefulWidget {
  final Course course;
  final VoidCallback onModuleChanged;

  const CourseDetailsScreen({
    super.key,
    required this.course,
    required this.onModuleChanged,
  });

  @override
  State<CourseDetailsScreen> createState() =>
      _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final course = widget.course;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Details'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.code,
                        style: TextStyle(
                          color: course.color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        course.title,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(course.description),
                      const SizedBox(height: 16),
                      Text(
                        'Instructor: ${course.instructor}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 22),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Course Progress',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${(course.progress * 100).round()}%',
                            style: TextStyle(
                              color: course.color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Semantics(
                        label: 'Course ${course.title} progress',
                        value: '${(course.progress * 100).round()} percent completed',
                        child: ExcludeSemantics(
                          child: LinearProgressIndicator(
                          value: course.progress,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(10),
                          backgroundColor: const Color(0xFFE9ECF3),
                          color: course.color,
                        ),
                      ),
                    ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Course Modules',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(course.modules.length, (index) {
                final completed =
                    course.completedModules.contains(index);

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: CheckboxListTile(
                    value: completed,
                    activeColor: course.color,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      course.modules[index],
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        decoration: completed
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text(
                      completed ? 'Completed' : 'Not completed',
                      style: TextStyle(
                        color: completed ? Colors.green : Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          course.completedModules.add(index);
                        } else {
                          course.completedModules.remove(index);
                        }
                      });

                      widget.onModuleChanged();
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// EDIT PROFILE DIALOG
// --------------------------------------------------

class EditProfileDialog extends StatefulWidget {
  final String currentName;
  final String currentEmail;

  const EditProfileDialog({
    super.key,
    required this.currentName,
    required this.currentEmail,
  });

  @override
  State<EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<EditProfileDialog> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    emailController = TextEditingController(text: widget.currentEmail);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void saveProfile() {
    if (!formKey.currentState!.validate()) return;

    Navigator.of(context).pop({
      'name': nameController.text.trim(),
      'email': emailController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final email = value?.trim() ?? '';
                  final emailRegex =
                      RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

                  if (!emailRegex.hasMatch(email)) {
                    return 'Enter a valid email address';
                  }

                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: saveProfile,
          child: const Text('Save Changes'),
        ),
      ],
    );
  }
}
