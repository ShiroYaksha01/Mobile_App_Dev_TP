Map<String, int> classifyScores(List<int> scores) {
  final counts = <String, int>{
    'A': 0,
    'B': 0,
    'C': 0,
    'D': 0,
    'F': 0,
  };

  for (final score in scores) {
    // Using switch expression
    final grade = switch (score) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _     => 'F',
    };
    counts[grade] = counts[grade]! + 1;
  }

  return counts;
}

// Test
void main() {
  final scores = [95, 82, 67, 91, 73, 58, 88, 45, 76, 99];
  print(classifyScores(scores));
  // Output: {A: 3, B: 2, C: 2, D: 1, F: 2}
}