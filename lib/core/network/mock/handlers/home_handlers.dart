import '../../api_response.dart';
import '../mock_database.dart';
import '../mock_handler.dart';

/// GET /home: resumo montado a partir dos outros recursos.
List<MockHandler> homeHandlers(MockDatabase db) => [
      MockRoute('GET', '/home', (_) {
        final onboarding = db.culture['progress'] as Map<String, dynamic>;
        final track = db.tracks.first;
        return ApiResponse.ok({
          'userName': db.currentUser['name'],
          'role': db.currentUser['role'],
          'team': 'Time ${db.currentUser['team']}',
          'moods': db.moodOptions,
          'onboarding': {
            'label': onboarding['label'],
            'value': onboarding['value'],
            'nextStep': onboarding['nextStep'],
          },
          'track': {
            'label': track['title'],
            'value': track['progress'],
            'nextStep': 'Próxima aula: ${track['nextLesson']}',
          },
          'news': db.homeNews,
          'contacts': db.contacts,
          'agenda': db.agenda,
          'pending': db.pending,
          'birthdays': db.homeBirthdays,
        });
      }),
    ];
