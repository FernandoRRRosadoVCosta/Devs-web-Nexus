import 'package:devs_web_nexora/core/navigation/app_routes.dart';
import 'package:devs_web_nexora/core/network/mock/mock_api_client.dart';
import 'package:devs_web_nexora/core/network/mock/mock_config.dart';
import 'package:devs_web_nexora/features/auth/data/api_auth_repository.dart';
import 'package:devs_web_nexora/features/auth/data/memory_session_store.dart';
import 'package:devs_web_nexora/features/auth/domain/auth_result.dart';
import 'package:devs_web_nexora/features/auth/domain/auth_session.dart';
import 'package:devs_web_nexora/features/auth/domain/user.dart';
import 'package:devs_web_nexora/features/culture/data/api_culture_repository.dart';
import 'package:devs_web_nexora/features/culture/domain/culture_repository.dart';
import 'package:devs_web_nexora/features/home/data/api_home_repository.dart';
import 'package:devs_web_nexora/features/home/data/api_mood_repository.dart';
import 'package:devs_web_nexora/features/home/domain/home_repository.dart';
import 'package:devs_web_nexora/features/news/data/api_news_publisher.dart';
import 'package:devs_web_nexora/features/news/data/api_news_repository.dart';
import 'package:devs_web_nexora/features/news/domain/news_repository.dart';
import 'package:devs_web_nexora/features/surveys/data/api_feedback_sender.dart';
import 'package:devs_web_nexora/features/surveys/data/api_mood_recorder.dart';
import 'package:devs_web_nexora/features/surveys/data/api_surveys_repository.dart';
import 'package:devs_web_nexora/features/surveys/domain/surveys_repository.dart';
import 'package:devs_web_nexora/nexus_site.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Sessão de teste, já logada ou não.
AuthSession testSession({bool loggedIn = false}) {
  final session = AuthSession(MemorySessionStore());
  if (loggedIn) {
    session.start(const AuthResult(
      token: 'teste',
      user: User(name: 'Ana', role: 'Dev Júnior', team: 'Produto', email: 'ana@nexus.example'),
    ));
  }
  return session;
}

/// Monta o site completo (rotas reais + API mockada sem atraso) no tamanho [size].
Future<AuthSession> pumpSite(
  WidgetTester tester, {
  String initialRoute = '/',
  bool loggedIn = false,
  Size size = const Size(1440, 1000),
  HomeRepository? homeRepository,
  CultureRepository? cultureRepository,
  NewsRepository? newsRepository,
  SurveysRepository? surveysRepository,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final api = MockApiClient.nexus(config: MockConfig.instant);
  final session = testSession(loggedIn: loggedIn);
  await tester.pumpWidget(
    NexusSite(
      initialRoute: initialRoute,
      routes: AppRoutes(
        session: session,
        authRepository: ApiAuthRepository(api),
        homeRepository: homeRepository ?? ApiHomeRepository(api),
        moodRepository: ApiMoodRepository(api),
        cultureRepository: cultureRepository ?? ApiCultureRepository(api),
        newsRepository: newsRepository ?? ApiNewsRepository(api),
        newsPublisher: ApiNewsPublisher(api),
        surveysRepository: surveysRepository ?? ApiSurveysRepository(api),
        moodRecorder: ApiMoodRecorder(api),
        feedbackSender: ApiFeedbackSender(api),
      ),
    ),
  );
  return session;
}

/// Nome da rota da página no topo (o que aparece na URL).
String? currentRoute(WidgetTester tester) {
  String? name;
  Navigator.of(tester.element(find.byType(Scaffold).last)).popUntil((route) {
    name = route.settings.name;
    return true;
  });
  return name;
}
