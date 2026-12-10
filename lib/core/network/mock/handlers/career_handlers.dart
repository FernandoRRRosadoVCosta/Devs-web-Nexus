import '../../api_response.dart';
import '../mock_database.dart';
import '../mock_handler.dart';

/// GET /career: cargo atual, próximo passo, competências e metas.
List<MockHandler> careerHandlers(MockDatabase db) => [
      MockRoute('GET', '/career', (_) => ApiResponse.ok(db.career)),
    ];
