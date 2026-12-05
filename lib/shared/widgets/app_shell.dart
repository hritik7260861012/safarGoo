import 'package:material_ui/material_ui.dart';

import '../../core/utils/responsive_utils.dart';
import 'app_footer.dart';
import 'app_header.dart';
import 'responsive_navigation.dart';

/// The public application shell: header, scrollable content, footer and mobile
/// bottom navigation. Used by every marketing and account route.
class PublicShell extends StatefulWidget {
  const PublicShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  @override
  State<PublicShell> createState() => _PublicShellState();
}

class _PublicShellState extends State<PublicShell> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant PublicShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.location != widget.location && _scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: AppDrawer(currentPath: widget.location),
      body: Column(
        children: <Widget>[
          AppHeader(
            currentPath: widget.location,
            onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: <Widget>[
                  widget.child,
                  const AppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar:
          isMobile ? AppBottomNavigation(currentPath: widget.location) : null,
    );
  }
}
