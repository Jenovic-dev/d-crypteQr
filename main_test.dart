import 'dart:io';
import 'package:sqlite3/sqlite3.dart';

void main() {
  final file = File("database.sqlite");

  print("Chemin absolu DB : ${file.absolute.path}");
  print("Existe ? : ${file.existsSync()}");

  final db = sqlite3.open(file.path);

  final tables = db.select(
    "SELECT name FROM sqlite_master WHERE type='table'"
  );



  print("\nTables trouvées :");
  print(tables);

  for (final t in tables) {
    print(t['name']);
  }

  db.execute("""
    CREATE TABLE test(
    id INTEGER
    )
    """);

  print("table test créée");


  db.dispose();
}