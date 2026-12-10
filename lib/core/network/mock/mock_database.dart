/// "Banco" em memória da API mockada, em formato JSON.
/// POST e PUT alteram estas listas; o GET seguinte já vê a mudança.
/// Os textos são os mesmos que as telas do site mostram.
class MockDatabase {
  int _nextId = 100;

  /// Gera um id novo para recursos criados via POST.
  String newId(String prefix) => '$prefix${_nextId++}';

  /// Usuário logado na sessão mockada.
  final Map<String, dynamic> currentUser = {
    'name': 'Ana',
    'role': 'Dev Júnior',
    'team': 'Produto',
    'email': 'ana@nexus.example',
  };

  /// Opções de humor: id da API -> rótulo (a Home envia o rótulo).
  final Map<String, String> moods = {'otimo': 'Ótimo', 'bem': 'Bem', 'neutro': 'Neutro', 'dificil': 'Difícil'};

  List<String> get moodOptions => moods.values.toList();

  /// Humores registrados via POST /mood.
  final List<Map<String, dynamic>> moodLog = [];

  /// Card "Últimas notícias" da Home.
  final List<Map<String, dynamic>> homeNews = [
    {'title': 'Novo programa de mentoria', 'date': 'Hoje'},
    {'title': 'Atualização da política de home office', 'date': 'Ontem'},
    {'title': 'Boas-vindas aos novos colegas', 'date': 'Seg'},
  ];

  /// Card "Agenda da semana" da Home.
  final List<Map<String, dynamic>> agenda = [
    {'title': 'Integração de novos', 'when': 'Seg 9h'},
    {'title': '1:1 com gestor', 'when': 'Qua 14h'},
    {'title': 'Workshop de feedback', 'when': 'Sex 10h'},
  ];

  /// Textos fixos da página Mural corporativo (GET /news).
  final Map<String, dynamic> newsPage = {
    'title': 'Mural corporativo',
    'labels': {
      'featured': 'Destaque',
      'read': 'Ler notícia',
      'publish': '+ Publicar notícia (RH)',
      'opening': 'Abrindo notícia (exemplo)',
      'published': 'Notícia publicada',
      'empty': 'Nenhuma notícia nesta categoria',
    },
    'featured': {
      'id': 'n1',
      'category': 'comunicados',
      'title': 'Novo programa de mentoria',
      'summary': 'Inscrições abertas para mentores e mentorados.',
      'when': 'Hoje',
      'thumbnail': 'house',
    },
  };

  /// Feed do mural; POST /news insere no início.
  final List<Map<String, dynamic>> news = [
    {
      'id': 'n2',
      'category': 'comunicados',
      'title': 'Política de benefícios',
      'summary': 'Confira as novas orientações',
      'when': 'Ontem',
      'thumbnail': 'house',
    },
    {
      'id': 'n3',
      'category': 'comunicados',
      'title': 'Boas-vindas aos novos colegas',
      'summary': 'Conheça quem chegou aos times',
      'when': 'Segunda',
      'thumbnail': 'circle',
    },
    {
      'id': 'n4',
      'category': 'reconhecimentos',
      'title': 'Time Produto entregou no prazo',
      'summary': 'Parabéns a toda a equipe',
      'when': 'Sexta',
      'thumbnail': 'star',
    },
  ];

  /// Categorias em que o RH pode publicar.
  final List<String> publishableCategories = ['comunicados', 'eventos'];

  /// Próximos eventos do mural (GET /events).
  final Map<String, dynamic> events = {
    'title': 'Próximos eventos',
    'items': [
      {'id': 'ev1', 'date': '12/12', 'title': 'Café com a liderança', 'location': 'Sala principal'},
      {'id': 'ev2', 'date': '15/12', 'title': 'Treinamento de segurança', 'location': 'On-line'},
      {'id': 'ev3', 'date': '18/12', 'title': 'Confraternização', 'location': 'A confirmar'},
    ],
  };

  /// Aniversariantes do mural (GET /birthdays).
  final Map<String, dynamic> birthdays = {
    'title': 'Aniversariantes da empresa',
    'items': [
      {'name': 'Carla', 'detail': 'Hoje faz 10 anos'},
      {'name': 'Diego', 'detail': 'Faz 1 ano'},
    ],
  };

  /// Textos e dados da página Pesquisas e feedback (GET /surveys).
  final Map<String, dynamic> surveysPage = {
    'title': 'Pesquisas e feedback',
    'subtitle': 'Sua voz ajuda a melhorar a empresa',
    'labels': {
      'moodTitle': 'Como você está hoje?',
      'moodRecorded': 'Humor registrado',
      'moodAlreadyRecorded': 'Você já registrou seu humor hoje',
      'feedbackTitle': 'Sugestões e feedback',
      'subjectLabel': 'Assunto',
      'messageLabel': 'Sua mensagem',
      'anonymousLabel': 'Enviar como anônimo',
      'sendLabel': 'Enviar',
      'feedbackSent': 'Sugestão enviada',
      'openSurveysTitle': 'Pesquisas abertas',
      'openingSurvey': 'Abrindo pesquisa (exemplo)',
      'answerSentTitle': 'Resposta enviada',
      'answerSentMessage': 'Obrigado por participar da pesquisa.',
      'weeklyMoodTitle': 'Humor da semana (RH)',
    },
    'weeklyMood': [
      {'mood': 'otimo', 'percent': 35},
      {'mood': 'bem', 'percent': 40},
      {'mood': 'neutro', 'percent': 15},
      {'mood': 'dificil', 'percent': 10},
    ],
  };

  /// Pesquisas abertas; a "clima-mensal" é respondida pelo card de clima.
  final List<Map<String, dynamic>> surveys = [
    {
      'id': 'clima-mensal',
      'title': 'Clima mensal',
      'status': 'Até 12/12',
      'cardTitle': 'Pesquisa de clima',
      'question': 'Você recomendaria a empresa como lugar para trabalhar?',
      'legend': '1 = de jeito nenhum · 5 = com certeza',
      'scale': 5,
      'answerLabel': 'Responder',
      'answeredLabel': 'Respondida',
      'score': null,
    },
    {'id': 'humor-semanal', 'title': 'Humor semanal', 'status': 'Aberta'},
  ];

  /// Respostas recebidas via POST /surveys/{id}/answer.
  final List<Map<String, dynamic>> surveyAnswers = [];

  /// Pesquisa mostrada no card "Pesquisa de clima".
  final String climateSurveyId = 'clima-mensal';

  /// "Minhas sugestões" (GET /suggestions); POST insere no topo.
  final Map<String, dynamic> suggestionsPage = {
    'title': 'Minhas sugestões',
    'newStatus': 'Em análise',
  };

  final List<Map<String, dynamic>> suggestions = [
    {'id': 'sg1', 'subject': 'Sala de estudos', 'message': 'Uma sala silenciosa para estudar.', 'author': 'Ana', 'status': 'Em análise'},
    {'id': 'sg2', 'subject': 'Horário flexível', 'message': 'Entrada entre 8h e 10h.', 'author': 'Ana', 'status': 'Respondida'},
    {'id': 'sg3', 'subject': 'Mais mentorias', 'message': 'Abrir mais turmas de mentoria.', 'author': null, 'status': 'Aprovada'},
  ];

  /// Página Cultura e onboarding (GET /culture). A Home usa o "progress".
  final Map<String, dynamic> culture = {
    'title': 'Cultura e onboarding',
    'subtitle': 'Valores, políticas, guias e materiais de apoio',
    'documentMessage': 'Abrindo documento (exemplo)',
    'values': {
      'title': 'Nossos valores',
      'items': ['Colaboração', 'Transparência', 'Aprendizado', 'Respeito'],
    },
    'missionVision': {
      'title': 'Missão e visão',
      'items': [
        {'label': 'Missão', 'text': 'Desenvolver pessoas'},
        {'label': 'Visão', 'text': 'Crescer juntos'},
        {'label': 'Valores', 'text': 'Agir com ética e transparência'},
      ],
    },
    'policies': {
      'title': 'Políticas',
      'items': [
        {'id': 'conduta', 'title': 'Código de conduta', 'format': 'PDF'},
        {'id': 'governanca', 'title': 'Política de governança e de compliance', 'format': 'PDF'},
        {'id': 'assedio', 'title': 'Conscientização e combate ao assédio', 'format': 'PDF'},
      ],
    },
    'onboardingGuide': {
      'title': 'Guia de onboarding',
      'doneLabel': 'Feito',
      'pendingLabel': 'Pendente',
      'steps': [
        {'id': 'empresa', 'title': 'Conheça a empresa', 'done': true},
        {'id': 'acessos', 'title': 'Configure acessos', 'done': true},
        {'id': 'padrinho', 'title': 'Fale com seu padrinho', 'done': false},
      ],
    },
    'resources': {
      'title': 'Materiais de apoio',
      'items': [
        {'id': 'manual', 'title': 'Manual do colaborador', 'actionLabel': 'Abrir'},
        {'id': 'contatos', 'title': 'Contatos úteis', 'actionLabel': 'Abrir'},
        {'id': 'faq', 'title': 'Perguntas frequentes', 'actionLabel': 'Abrir'},
      ],
    },
    'firstDays': {
      'title': 'Primeiros 90 dias',
      'items': [
        {'label': 'Dia 1', 'description': 'Boas-vindas'},
        {'label': 'Dia 30', 'description': 'Primeira entrega'},
        {'label': 'Dia 90', 'description': 'Avaliação'},
      ],
    },
    'contacts': {
      'title': 'A quem recorrer',
      'items': [
        {'subject': 'Acessos e equipamentos', 'owner': 'TI'},
        {'subject': 'Benefícios e férias', 'owner': 'RH'},
        {'subject': 'Rotina do time', 'owner': 'Gestor'},
      ],
    },
    'progress': {
      'title': 'Progresso do onboarding',
      'label': 'Primeiros passos',
      'value': 0.6,
      'nextStep': 'Próximo: ler o código de conduta',
      'actionLabel': 'Continuar',
      'actionMessage': 'Próximo passo: ler o código de conduta',
    },
  };

  /// Diretora: raiz do organograma.
  final Map<String, dynamic> director = {
    'id': 'marina',
    'name': 'Marina',
    'role': 'Diretora',
    'team': 'Diretoria',
    'email': 'marina@nexus.example',
    'managerId': null,
  };

  final List<Map<String, dynamic>> employees = [
    {'id': 'ana', 'name': 'Ana', 'role': 'Dev Júnior', 'team': 'Produto', 'email': 'ana@nexus.example', 'managerId': 'bruno'},
    {'id': 'bruno', 'name': 'Bruno', 'role': 'Gerente de Produto', 'team': 'Produto', 'email': 'bruno@nexus.example', 'managerId': 'marina'},
    {'id': 'carla', 'name': 'Carla', 'role': 'Analista de RH', 'team': 'Pessoas', 'email': 'carla@nexus.example', 'managerId': 'marina'},
    {'id': 'diego', 'name': 'Diego', 'role': 'Dev Pleno', 'team': 'Produto', 'email': 'diego@nexus.example', 'managerId': 'bruno'},
    {'id': 'julia', 'name': 'Júlia', 'role': 'Designer', 'team': 'Produto', 'email': 'julia@nexus.example', 'managerId': 'bruno'},
    {'id': 'rafael', 'name': 'Rafael', 'role': 'Analista de Dados', 'team': 'Produto', 'email': 'rafael@nexus.example', 'managerId': 'bruno'},
  ];

  final List<Map<String, dynamic>> tracks = [
    {
      'id': 'comunicacao',
      'title': 'Comunicação',
      'progress': 0.4,
      'nextLesson': 'Escuta ativa',
      'lessons': [
        {'title': 'Comunicação não violenta', 'duration': '20 min', 'done': true},
        {'title': 'Feedback no dia a dia', 'duration': '25 min', 'done': true},
        {'title': 'Escuta ativa', 'duration': '30 min', 'done': false},
        {'title': 'Apresentações curtas', 'duration': '25 min', 'done': false},
        {'title': 'Comunicação escrita', 'duration': '20 min', 'done': false},
      ],
    },
    {
      'id': 'lideranca',
      'title': 'Liderança',
      'progress': 0.0,
      'nextLesson': 'Papéis de liderança',
      'lessons': [
        {'title': 'Papéis de liderança', 'duration': '20 min', 'done': false},
        {'title': 'Conversas difíceis', 'duration': '30 min', 'done': false},
        {'title': 'Delegação', 'duration': '25 min', 'done': false},
      ],
    },
  ];

  final Map<String, dynamic> career = {
    'currentRole': 'Dev Júnior',
    'nextRole': 'Dev Pleno',
    'progress': 0.3,
    'skills': [
      {'name': 'Flutter', 'level': 'Intermediário'},
      {'name': 'Comunicação', 'level': 'Em desenvolvimento'},
      {'name': 'Testes automatizados', 'level': 'Básico'},
    ],
    'goals': ['Concluir a trilha de Comunicação', 'Liderar uma entrega do time'],
  };

  /// Pessoas de referência da Ana (card "A quem recorrer").
  final List<Map<String, dynamic>> contacts = [
    {'name': 'Carla', 'role': 'RH'},
    {'name': 'Bruno', 'role': 'Meu gestor'},
    {'name': 'Diego', 'role': 'Meu padrinho'},
  ];

  final List<Map<String, dynamic>> pending = [
    {'title': 'Pesquisa de clima', 'detail': 'Até sexta'},
    {'title': 'Política de home office', 'detail': 'Ler'},
    {'title': 'Módulo 3 da trilha', 'detail': '30 min'},
  ];

  /// Card "Aniversários e chegadas" da Home.
  final List<Map<String, dynamic>> homeBirthdays = [
    {'name': 'Diego', 'occasion': 'Aniversário'},
    {'name': 'Júlia', 'occasion': 'Nova no time'},
    {'name': 'Rafael', 'occasion': '1 ano de casa'},
  ];

  /// Procura um item pelo id; null se não existir.
  static Map<String, dynamic>? findById(List<Map<String, dynamic>> list, String id) {
    for (final item in list) {
      if (item['id'] == id) return item;
    }
    return null;
  }
}
