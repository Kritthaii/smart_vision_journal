// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [JournalDetailScreen]
class JournalDetailRoute extends PageRouteInfo<JournalDetailRouteArgs> {
  JournalDetailRoute({
    Key? key,
    required Journal journal,
    List<PageRouteInfo>? children,
  }) : super(
          JournalDetailRoute.name,
          args: JournalDetailRouteArgs(
            key: key,
            journal: journal,
          ),
          initialChildren: children,
        );

  static const String name = 'JournalDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<JournalDetailRouteArgs>();
      return JournalDetailScreen(
        key: args.key,
        journal: args.journal,
      );
    },
  );
}

class JournalDetailRouteArgs {
  const JournalDetailRouteArgs({
    this.key,
    required this.journal,
  });

  final Key? key;

  final Journal journal;

  @override
  String toString() {
    return 'JournalDetailRouteArgs{key: $key, journal: $journal}';
  }
}

/// generated route for
/// [PickImageScreen]
class PickImageRoute extends PageRouteInfo<void> {
  const PickImageRoute({List<PageRouteInfo>? children})
      : super(
          PickImageRoute.name,
          initialChildren: children,
        );

  static const String name = 'PickImageRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PickImageScreen();
    },
  );
}
