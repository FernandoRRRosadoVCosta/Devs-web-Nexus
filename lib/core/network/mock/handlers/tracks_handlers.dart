import '../../api_response.dart';
import '../mock_database.dart';
import '../mock_handler.dart';

/// GET /tracks (resumo) e GET /tracks/{id} (com as aulas).
List<MockHandler> tracksHandlers(MockDatabase db) => [
      MockRoute('GET', '/tracks', (_) {
        return ApiResponse.ok([
          for (final t in db.tracks)
            {'id': t['id'], 'title': t['title'], 'progress': t['progress'], 'nextLesson': t['nextLesson']},
        ]);
      }),
      MockRoute('GET', '/tracks/{id}', (req) {
        final track = MockDatabase.findById(db.tracks, req.params['id']!);
        if (track == null) return const ApiResponse.error(404, 'Trilha não encontrada');
        return ApiResponse.ok(track);
      }),
    ];
