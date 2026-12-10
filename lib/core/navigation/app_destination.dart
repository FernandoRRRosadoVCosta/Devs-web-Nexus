import 'package:flutter/material.dart';

/// Itens do menu lateral (rótulo, ícone e rota). O menu é montado a partir
/// desta lista: para um item novo, basta incluí-lo aqui e criar a rota.
enum AppDestination {
  home('Início', Icons.home_outlined, '/inicio'),
  culture('Cultura e onboarding', Icons.emoji_objects_outlined, '/cultura'),
  news('Mural corporativo', Icons.newspaper_outlined, '/noticias'),
  surveys('Pesquisas e feedback', Icons.poll_outlined, '/pesquisas'),
  people('Colaboradores', Icons.people_outline, '/colaboradores'),
  orgChart('Organograma', Icons.account_tree_outlined, '/organograma'),
  tracks('Trilhas', Icons.school_outlined, '/trilhas'),
  career('Minha carreira', Icons.trending_up, '/carreira');

  const AppDestination(this.label, this.icon, this.route);

  final String label;
  final IconData icon;
  final String route;
}
