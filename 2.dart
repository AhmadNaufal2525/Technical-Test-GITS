import 'dart:io';

class Soal2 {
  void DenseRanking(List<int> playerScores, List<int> GITSscores) {
    Set<int> uniqueScores = playerScores.toSet();
    List<int> sortedScores = uniqueScores.toList()..sort((b, a) => a.compareTo(b));
    List <int> ranks = [];

    for (int score in GITSscores) {
      int rank = 1;
      for (int s in sortedScores) {
        if (score < s) {
          rank++;
        } else {
          break;
        }
      }
      ranks.add(rank);
      
    }
    print('Output: ${ranks.join(' ')}');
  }
}

void main() {
  stdout.write('Jumlah Player: ');
  int playerCount = int.parse(stdin.readLineSync()!);

  stdout.write('Player Score: ');
  List<int> playerScore = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  if (playerCount != playerScore.length) {
    print('Error: Jumlah Input Player dan Player Score tidak sesuai.');
    return;
  }

  stdout.write('GITS Played Games: ');
  int GITSplayedGames = int.parse(stdin.readLineSync()!);

  stdout.write('GITS Scores: ');
  List <int> GITSscores = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  if (GITSplayedGames != GITSscores.length) {
    print('Error: Jumlah Input Played Games dan GITS Score tidak sesuai.');
    return;
  }

  Soal2 soal2 = Soal2();
  soal2.DenseRanking(playerScore, GITSscores);
}
