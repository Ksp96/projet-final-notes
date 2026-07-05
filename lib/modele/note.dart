/// Modèle représentant une note de l'application.
class Note {
  int? id;
  String contenu;

  /// Constructeur complet (note déjà en base, avec id).
  Note({required this.id, required this.contenu});

  /// Constructeur sans id (avant insertion en base).
  Note.sansId({required this.contenu}) : id = null;

  /// Convertit la note en Map pour l'insertion/mise à jour SQLite.
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{'contenu': contenu};
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  /// Reconstruit une note depuis une ligne de la base.
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(id: map['id'] as int?, contenu: map['contenu'] as String);
  }
}
