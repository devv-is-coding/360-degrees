/// What is wrong with an agency's folder, in words its editor can act on: all of it at once.
class AgencyProblem implements Exception {
  AgencyProblem(this.problems);

  final List<String> problems;

  @override
  String toString() => problems.map((problem) => '  - $problem').join('\n');
}
