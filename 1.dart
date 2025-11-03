import 'dart:io';

class Soal1 {
  void SloaneFunction(int n) {
    List<int> Results = [];
    for (int i = 0; i < n; i++) {
      int rumus = (i * (i + 1)) ~/ 2 + 1; // Rumus Sloane Function n(n+1)/2 + 1
      Results.add(rumus);
    }
    print('Output: ${Results.join('-')}');
  }
}

void main() {
  stdout.write('Input: ');
  int input = int.parse(stdin.readLineSync()!);
  Soal1 soal1 = Soal1();
  soal1.SloaneFunction(input);
}
