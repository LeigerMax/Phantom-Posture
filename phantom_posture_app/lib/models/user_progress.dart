/// Représente la progression de l'utilisateur dans le programme
///
/// Utilisé pour :
/// - Calculer le nombre de jours depuis l'inscription
/// - Adapter la stratégie de notifications (décroissance progressive)
/// - Suivre l'historique et les stats (future évolution)
class UserProgress {
  /// Date de première utilisation de l'app
  final DateTime startDate;

  UserProgress({required this.startDate});

  /// Calcule le nombre de jours écoulés depuis l'inscription
  int get daysSinceStart {
    final now = DateTime.now();
    final difference = now.difference(startDate);
    return difference.inDays;
  }

  /// Factory pour créer une nouvelle progression (jour 1)
  factory UserProgress.newUser() {
    return UserProgress(startDate: DateTime.now());
  }

  /// Sérialisation vers JSON pour SharedPreferences
  Map<String, dynamic> toJson() {
    return {'startDate': startDate.toIso8601String()};
  }

  /// Désérialisation depuis JSON
  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(startDate: DateTime.parse(json['startDate'] as String));
  }

  @override
  String toString() {
    return 'UserProgress(startDate: $startDate, daysSinceStart: $daysSinceStart)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserProgress && other.startDate == startDate;
  }

  @override
  int get hashCode => startDate.hashCode;
}
