import 'package:flutter/material.dart';
import '../../features/auth/presentation/pages/splash_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/quiz/presentation/pages/lightning_round_screen.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  // Route Names
  static const String splash = '/';
  static const String home = '/home';
  static const String lightningRound = '/lightning-round';
  static const String adventureMode = '/adventure-mode';
  static const String tournamentArena = '/tournament-arena';
  static const String studyMode = '/study-mode';
  static const String creativeMode = '/creative-mode';
  static const String aiChallenge = '/ai-challenge';
  static const String liveShow = '/live-show';
  static const String battleRoyale = '/battle-royale';
  static const String teamBattle = '/team-battle';
  static const String storyMode = '/story-mode';
  static const String arExperience = '/ar-experience';
  static const String vrImmersion = '/vr-immersion';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final name = settings.name ?? '';

    switch (name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case lightningRound:
        return MaterialPageRoute(
          builder: (_) => const LightningRoundScreen(),
          settings: settings,
        );
      case adventureMode:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Adventure Mode - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case tournamentArena:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Tournament Arena - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case studyMode:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Study Mode - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case creativeMode:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Creative Mode - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case aiChallenge:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('AI Challenge - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case liveShow:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Live Show - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case battleRoyale:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Battle Royale - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case teamBattle:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Team Battle - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case storyMode:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Story Mode - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case arExperience:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('AR Experience - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      case vrImmersion:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('VR Immersion - Coming Soon!'),
            ),
          ),
          settings: settings,
        );
      default:
        // Default route - redirect to home
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
    }
  }
}
