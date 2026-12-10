import '../../api_response.dart';
import '../mock_database.dart';
import '../mock_handler.dart';

/// GET, POST /employees e PUT /employees/{id}.
List<MockHandler> employeesHandlers(MockDatabase db) => [
      MockRoute('GET', '/employees', (_) => ApiResponse.ok(db.employees)),
      MockRoute('POST', '/employees', (req) {
        final name = req.field('name');
        if (name.isEmpty) return const ApiResponse.error(400, 'Informe o nome do colaborador');
        final employee = {
          'id': db.newId('emp'),
          'name': name,
          'role': req.field('role'),
          'team': req.field('team'),
          'email': req.field('email'),
          // Sem gestor informado, fica abaixo da diretora
          'managerId': req.field('managerId').isEmpty ? db.director['id'] : req.field('managerId'),
        };
        db.employees.add(employee);
        return ApiResponse.created(employee);
      }),
      MockRoute('PUT', '/employees/{id}', (req) {
        final employee = MockDatabase.findById(db.employees, req.params['id']!);
        if (employee == null) return const ApiResponse.error(404, 'Colaborador não encontrado');
        // Atualiza só os campos enviados (o id não muda)
        for (final key in const ['name', 'role', 'team', 'email', 'managerId']) {
          if (req.body?.containsKey(key) ?? false) employee[key] = req.body![key];
        }
        return ApiResponse.ok(employee);
      }),
    ];
