import 'question.dart';

class RemoteDatabase {
  final String version;
  final List<Question> questions;

  RemoteDatabase({required this.version, required this.questions});
}
