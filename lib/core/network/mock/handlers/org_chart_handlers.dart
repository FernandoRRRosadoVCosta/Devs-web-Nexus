import '../../api_response.dart';
import '../mock_database.dart';
import '../mock_handler.dart';

/// GET /org-chart: árvore a partir da diretora, montada com os colaboradores atuais.
List<MockHandler> orgChartHandlers(MockDatabase db) => [
      MockRoute('GET', '/org-chart', (_) => ApiResponse.ok(_node(db, db.director))),
    ];

// Nó do organograma com os subordinados diretos
Map<String, dynamic> _node(MockDatabase db, Map<String, dynamic> person) => {
      'id': person['id'],
      'name': person['name'],
      'role': person['role'],
      'children': [
        for (final e in db.employees)
          if (e['managerId'] == person['id']) _node(db, e),
      ],
    };
