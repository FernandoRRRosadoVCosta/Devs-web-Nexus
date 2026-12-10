import '../mock_database.dart';
import '../mock_handler.dart';
import 'auth_handlers.dart';
import 'career_handlers.dart';
import 'culture_handler.dart';
import 'employees_handlers.dart';
import 'home_handlers.dart';
import 'news_handler.dart';
import 'org_chart_handlers.dart';
import 'surveys_handler.dart';
import 'tracks_handlers.dart';

/// Todos os endpoints mockados do Nexus, compartilhando o mesmo banco.
List<MockHandler> nexusHandlers(MockDatabase db) => [
      ...authHandlers(db),
      ...homeHandlers(db),
      ...newsHandlers(db),
      ...surveysHandlers(db),
      ...cultureHandlers(db),
      ...employeesHandlers(db),
      ...orgChartHandlers(db),
      ...tracksHandlers(db),
      ...careerHandlers(db),
    ];
