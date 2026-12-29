import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/layout/admin_drawer.dart';
import 'package:flutterbase/core/common/widgets/layout/admin_footer.dart';
import 'package:flutterbase/core/common/widgets/layout/admin_navigation.dart';
import 'package:flutterbase/core/common/widgets/layout/app_drawer.dart';
import 'package:flutterbase/core/common/widgets/layout/app_navigation.dart';
import 'package:flutterbase/core/common/widgets/layout/footer.dart';
import 'package:flutterbase/core/common/widgets/layout/user_drawer.dart';
import 'package:flutterbase/core/common/widgets/layout/user_footer.dart';
import 'package:flutterbase/core/common/widgets/layout/user_navigation.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

class AppLayout extends StatelessWidget {
  final Widget child;
  final bool isAdmin;
  final bool isUser;

  const AppLayout({
    Key? key,
    required this.child,
    this.isAdmin = false,
    this.isUser = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 600;
    final scaffoldKey = GlobalKey<ScaffoldState>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<AuthController>(
      init: AuthController(),
      builder: (authController) {
        final isAuthenticated = authController.isAuthenticated.value;

        return Scaffold(
          key: scaffoldKey,
          appBar: !isLargeScreen
              ? AppBar(
                  toolbarHeight: 65, // Fixed height
                  automaticallyImplyLeading: false,
                  titleSpacing: 0,
                  leading: IconButton(
                    icon: Icon(
                      Icons.menu,
                      color:
                          isDarkMode ? Colors.white : const Color(0xFF0EA5E9),
                    ),
                    onPressed: () => scaffoldKey.currentState?.openDrawer(),
                  ),
                  title: Container(
                    height: 65,
                    child: _buildAppBar(isAuthenticated),
                  ),
                  backgroundColor:
                      isDarkMode ? const Color(0xFF0D1C30) : Colors.white,
                )
              : null,
          drawer: !isLargeScreen ? _buildDrawer(isAuthenticated) : null,
          body: Container(
            color: isDarkMode ? const Color(0xFF071327) : Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isLargeScreen)
                  SizedBox(
                    width: 250,
                    child: _buildDrawer(isAuthenticated),
                  ),
                Expanded(
                  child: Column(
                    children: [
                      if (isLargeScreen) _buildAppBar(isAuthenticated),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              child,
                              const SizedBox(height: 20),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: _buildFooter(),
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
          ),
        );
      },
    );
  }

  Widget _buildAppBar(bool isAuthenticated) {
    if (isAdmin) {
      return const AdminNavigationBar();
    } else if (isUser && isAuthenticated) {
      return const UserNavigationBar();
    } else {
      return const AppNavigationBar();
    }
  }

  Widget _buildDrawer(bool isAuthenticated) {
    if (isAdmin) {
      return const AdminDrawer();
    } else if (isUser && isAuthenticated) {
      return const UserDrawer();
    } else {
      return const AppDrawer();
    }
  }

  Widget _buildFooter() {
    if (isAdmin) {
      return const AdminFooter();
    } else if (isUser) {
      return const UserFooter();
    } else {
      return const AppFooter();
    }
  }
}
// class AppLayout extends StatelessWidget {
//   final Widget child;
//   final bool isAdmin;
//   final bool isUser;

//   const AppLayout({
//     Key? key,
//     required this.child,
//     this.isAdmin = false,
//     this.isUser = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final isLargeScreen = MediaQuery.of(context).size.width > 600;
//     final scaffoldKey = GlobalKey<ScaffoldState>();
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;

//     return GetBuilder<AuthController>(
//       init: AuthController(),
//       builder: (authController) {
//         final isAuthenticated = authController.isAuthenticated.value;

//         return Scaffold(
//           key: scaffoldKey,
//           appBar: !isLargeScreen
//               ? PreferredSize(
//                   preferredSize: const Size.fromHeight(65),
//                   child: Stack(
//                     children: [
//                       _buildAppBar(isAuthenticated),
//                       // Drawer Icon
//                       Positioned(
//                         left: 0,
//                         top: 0,
//                         bottom: 0,
//                         child: Container(
//                           width: 56,
//                           decoration: BoxDecoration(
//                             color: isDarkMode
//                                 ? const Color(0xFF1E293B)
//                                 : Colors.white,
//                             border: Border(
//                               right: BorderSide(
//                                 color: isDarkMode
//                                     ? const Color(0xFF4B5563)
//                                     : Colors.grey.shade200,
//                                 width: 1,
//                               ),
//                             ),
//                           ),
//                           child: IconButton(
//                             icon: Icon(
//                               Icons.menu,
//                               color: isDarkMode
//                                   ? Colors.white
//                                   : const Color(0xFF0EA5E9),
//                             ),
//                             onPressed: () =>
//                                 scaffoldKey.currentState?.openDrawer(),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               : null,
//           drawer: !isLargeScreen ? _buildDrawer(isAuthenticated) : null,
//           body: Container(
//             color: isDarkMode ? const Color(0xFF071327) : Colors.white,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isLargeScreen)
//                   SizedBox(
//                     width: 250,
//                     child: _buildDrawer(isAuthenticated),
//                   ),
//                 Expanded(
//                   child: Column(
//                     children: [
//                       if (isLargeScreen) _buildAppBar(isAuthenticated),
//                       Expanded(
//                         child: SingleChildScrollView(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.stretch,
//                             children: [
//                               child,
//                               const SizedBox(height: 20),
//                               Padding(
//                                 padding: const EdgeInsets.all(20.0),
//                                 child: _buildFooter(),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildAppBar(bool isAuthenticated) {
//     if (isAdmin) {
//       return const AdminNavigationBar();
//     } else if (isUser && isAuthenticated) {
//       return const UserNavigationBar();
//     } else {
//       return const AppNavigationBar();
//     }
//   }

//   Widget _buildDrawer(bool isAuthenticated) {
//     if (isAdmin) {
//       return const AdminDrawer();
//     } else if (isUser && isAuthenticated) {
//       return const UserDrawer();
//     } else {
//       return const AppDrawer();
//     }
//   }

//   Widget _buildFooter() {
//     if (isAdmin) {
//       return const AdminFooter();
//     } else if (isUser) {
//       return const UserFooter();
//     } else {
//       return const AppFooter();
//     }
//   }
// }

////------old code
// class AppLayout extends StatelessWidget {
//   final Widget child;
//   final bool isAdmin;
//   final bool isUser;

//   const AppLayout({
//     Key? key,
//     required this.child,
//     this.isAdmin = false,
//     this.isUser = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(kToolbarHeight),
//         // 🔥 FIX: Use GetBuilder for safer state management
//         child: GetBuilder<AuthController>(
//           init: AuthController(),
//           builder: (authController) => _buildAppBar(authController),
//         ),
//       ),
//       drawer: GetBuilder<AuthController>(
//         init: AuthController(),
//         builder: (authController) => _buildDrawer(authController),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   child,
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: _buildFooter(),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAppBar(AuthController authController) {
//     if (isAdmin) {
//       return const AdminNavigationBar();
//     } else if (isUser && authController.isAuthenticated.value) {
//       return const UserNavigationBar();
//     } else {
//       return const AppNavigationBar();
//     }
//   }

//   Widget _buildDrawer(AuthController authController) {
//     if (isAdmin) {
//       return const AdminDrawer();
//     } else if (isUser && authController.isAuthenticated.value) {
//       return const UserDrawer();
//     } else {
//       return const AppDrawer();
//     }
//   }

//   Widget _buildFooter() {
//     if (isAdmin) {
//       return const AdminFooter();
//     } else if (isUser) {
//       return const UserFooter();
//     } else {
//       return const AppFooter();
//     }
//   }
// }
