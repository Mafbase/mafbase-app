import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:seating_generator_web/app/bloc_observer.dart';
import 'package:seating_generator_web/app/di/dependency_scope.dart';
import 'package:seating_generator_web/app/guards/auth_guard.dart';
import 'package:seating_generator_web/app/guards/rail_wrapper_guard.dart';
import 'package:seating_generator_web/app/localization_delegates.dart';
import 'package:seating_generator_web/app/router.dart';
import 'package:seating_generator_web/common/theme/app_theme.dart';
import 'package:seating_generator_web/common/widgets/route_loading_placeholder.dart';
import 'package:seating_generator_web/common/widgets/side_status_bar_adapter.dart';
import 'package:seating_generator_web/core/monitoring/sentry_sanitizer.dart';
import 'package:seating_generator_web/firebase_options.dart';
import 'package:seating_generator_web/l10n/app_localizations.dart';
import 'package:seating_generator_web/utils.dart';
import 'package:seating_generator_web/utils/splash_manager.dart';
import 'package:seating_generator_web/utils/web_theme_color/web_theme_color.dart';
import 'package:seating_generator_web/utils/widget_extensions.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:url_strategy/url_strategy.dart';

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => super.dragDevices.toSet()..add(PointerDeviceKind.mouse);
}

void main() async {
  if (!kDebugMode) {
    runZonedGuarded(
      () async {
        await SentryFlutter.init(
          (options) {
            options.dsn = sentryUrl;
            options.tracesSampleRate = 1.0;
            options.beforeSend = sanitizeSentryEvent;
            options.beforeSendTransaction = sanitizeSentryEvent;
            options.beforeBreadcrumb = sanitizeSentryBreadcrumb;
          },
          appRunner: _startApp,
        );
      },
      (error, stack) async {
        Sentry.captureException(error, stackTrace: stack);
      },
    );
  } else {
    _startApp();
  }
}

extension LocationPathExt on RemoteMessage {
  String? get location {
    final pushLocation = data['location'] as String?;
    final initUri = pushLocation == null ? null : Uri.parse(pushLocation);
    final initPath = initUri == null ? null : initUri.path + initUri.query;
    return initPath;
  }
}

void _startApp() async {
  WidgetsBinding? binding;
  setPathUrlStrategy();
  if (!kIsWeb) {
    binding = WidgetsFlutterBinding.ensureInitialized();
  }
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  final initPush = await FirebaseMessaging.instance.getInitialMessage().onError((_, __) => null);
  SplashManager.deferSplash(
    binding ??= WidgetsFlutterBinding.ensureInitialized(),
  );

  Bloc.observer = AppBlocObserver();

  final scope = DependencyScope();

  runApp(
    MafbaseApp(
      scope: scope,
      initLocation: initPush?.location,
    ),
  );
}

class MafbaseApp extends StatefulWidget {
  final String? initLocation;
  final DependencyScope scope;

  const MafbaseApp({
    super.key,
    this.initLocation,
    required this.scope,
  });

  @override
  State<MafbaseApp> createState() => _MafbaseAppState();
}

class _MafbaseAppState extends State<MafbaseApp> {
  late final _appRouter = AppRouter(
    authGuard: AuthGuard(widget.scope.authNotifier, widget.scope),
    railWrapperGuard: RailWrapperGuard(),
    navigatorKey: rootNavigationKey,
  );
  StreamSubscription? subscription;
  bool _initLocationConsumed = false;

  @override
  void initState() {
    super.initState();
    subscription = FirebaseMessaging.onMessageOpenedApp
        .map((e) => e.location)
        .where((path) => path != null)
        .cast<String>()
        .listen((path) => _appRouter.navigatePath(path, includePrefixMatches: true));
  }

  @override
  void dispose() {
    subscription?.cancel();
    widget.scope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DependencyScopeWidget(
        scope: widget.scope,
        child: MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => widget.scope.authNotifier),
          ],
          child: Builder(
            builder: (context) {
              return MaterialApp.router(
                scrollBehavior: MyCustomScrollBehavior(),
                title: 'Mafbase',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light(isMobile: context.isMobile),
                darkTheme: AppTheme.dark(isMobile: context.isMobile),
                themeMode: ThemeMode.system,
                routerConfig: _appRouter.config(
                  includePrefixMatches: true,
                  placeholder: RouteLoadingPlaceholder.builder,
                  deepLinkBuilder: (deepLink) {
                    // Handle initial push notification deep link (only once)
                    if (widget.initLocation != null && !_initLocationConsumed) {
                      _initLocationConsumed = true;
                      return DeepLink.path(widget.initLocation!);
                    }
                    // Redirect fragment-based deep links (/#/club → /club)
                    final uri = deepLink.uri;
                    if (uri.fragment.isNotEmpty) {
                      return DeepLink.path('/${uri.fragment}');
                    }
                    return deepLink;
                  },
                ),
                localizationsDelegates: appLocalizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                builder: (context, child) {
                  return _WebThemeColorUpdater(
                    child: MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        textScaler: TextScaler.noScaling,
                        boldText: false,
                      ),
                      child: SideStatusBarAdapter(child: child ?? const SizedBox.shrink()),
                    ),
                  );
                },
              );
            },
          ),
        ),
      );
}

class _WebThemeColorUpdater extends StatefulWidget {
  final Widget child;

  const _WebThemeColorUpdater({required this.child});

  @override
  State<_WebThemeColorUpdater> createState() => _WebThemeColorUpdaterState();
}

class _WebThemeColorUpdaterState extends State<_WebThemeColorUpdater> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (kIsWeb) {
      final color = Theme.of(context).appBarTheme.backgroundColor;
      if (color != null) {
        final argb = color.toARGB32();
        final hex = '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
        setWebThemeColor(hex);
      }
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
