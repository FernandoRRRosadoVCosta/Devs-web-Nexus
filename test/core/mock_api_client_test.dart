import 'package:devs_web_nexora/core/network/api_exception.dart';
import 'package:devs_web_nexora/core/network/mock/mock_api_client.dart';
import 'package:devs_web_nexora/core/network/mock/mock_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MockApiClient api;

  // Banco novo e sem atraso a cada teste
  setUp(() => api = MockApiClient.nexus(config: MockConfig.instant));

  test('login válido devolve token e a usuária Ana', () async {
    final response = await api.post('/auth/login', body: {'email': 'ana@nexus.example', 'password': '123456'});

    expect(response.statusCode, 200);
    final data = response.data! as Map<String, dynamic>;
    expect(data['token'], isNotEmpty);
    expect(data['user'], containsPair('name', 'Ana'));
    expect(data['user'], containsPair('role', 'Dev Júnior'));
    expect(data['user'], containsPair('team', 'Produto'));
  });

  test('login com a senha "erro123" devolve 401', () async {
    final response = await api.post('/auth/login', body: {'email': 'ana@nexus.example', 'password': 'erro123'});

    expect(response.statusCode, 401);
    expect(response.requireData<Map<String, dynamic>>, throwsA(isA<UnauthorizedException>()));
  });

  test('GET /home devolve o resumo da Home', () async {
    final response = await api.get('/home');

    expect(response.statusCode, 200);
    final data = response.data! as Map<String, dynamic>;
    expect(data['userName'], 'Ana');
    expect(data['team'], 'Time Produto');
    expect((data['news'] as List).first, {'title': 'Novo programa de mentoria', 'date': 'Hoje'});
  });

  test('POST /employees aparece no GET /employees seguinte', () async {
    final before = (await api.get('/employees')).data! as List;
    final created = await api.post('/employees', body: {'name': 'Lucas', 'role': 'Estagiário', 'team': 'Produto'});

    expect(created.statusCode, 201);
    final after = (await api.get('/employees')).data! as List;
    expect(after, hasLength(before.length + 1));
    expect(after.last, containsPair('name', 'Lucas'));
  });

  test('rota inexistente devolve 404', () async {
    final response = await api.get('/nao-existe');

    expect(response.statusCode, 404);
    expect(response.ensureSuccess, throwsA(isA<ApiException>().having((e) => e.statusCode, 'statusCode', 404)));
  });

  test('PUT /employees/{id} altera e GET /org-chart reflete', () async {
    final updated = await api.put('/employees/diego', body: {'role': 'Dev Sênior'});
    expect(updated.statusCode, 200);

    final chart = (await api.get('/org-chart')).data! as Map<String, dynamic>;
    expect(chart['name'], 'Marina');
    final bruno = (chart['children'] as List).firstWhere((c) => c['name'] == 'Bruno') as Map;
    final diego = (bruno['children'] as List).firstWhere((c) => c['name'] == 'Diego') as Map;
    expect(diego['role'], 'Dev Sênior');

    expect((await api.put('/employees/ninguem', body: {})).statusCode, 404);
  });

  test('failRate 1 lança NetworkException', () async {
    final offline = MockApiClient.nexus(config: const MockConfig(minDelay: Duration.zero, maxDelay: Duration.zero, failRate: 1));

    expect(() => offline.get('/home'), throwsA(isA<NetworkException>()));
  });
}
