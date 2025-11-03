import 'dart:io';

class Soal3 {
  void highestPalindrome(String s, int k) {
    List<String> chars = s.split('');
    int left = 0;
    int right = chars.length - 1;
    int diff = 0;

    // Menghitungan jumlah perbedaan antara karakter kiri dan kanan
    while (left < right) {
      if (chars[left] != chars[right]) {
        diff++;
      }
      left++;
      right--;
    }

    // Jika k kurang dari jumlah perbedaan, palindrome tidak terbentuk
    if (k < diff) {
      print('Output: -1');
      return;
    }

    left = 0;
    right = chars.length - 1;
    int remainingChanges = k;

    // Membuat palindrome dengan nilai tertinggi
    while (left <= right) {
      if (left == right) {
        // Jika di berada ditengah dan masih ada perubahan tersisa
        if (remainingChanges > 0) {
          chars[left] = '9';
        }
      } else {
        if (chars[left] != chars[right]) {
          // Jika karakter berbeda
          if (chars[left] != '9' &&
              chars[right] != '9' &&
              remainingChanges - 2 >= diff - 1) {
            chars[left] = '9';
            chars[right] = '9';
            remainingChanges -= 2;
          } else {
            // Ganti dengan karakter yang lebih besar
            String maxChar =
                chars[left].compareTo(chars[right]) > 0 ? chars[left] : chars[right];
            chars[left] = maxChar;
            chars[right] = maxChar;
            remainingChanges -= 1;
          }
          diff--;
        } else if (chars[left] != '9' && remainingChanges - 2 >= diff) {
          // Jika karakter sama tapi bukan '9'
          chars[left] = '9';
          chars[right] = '9';
          remainingChanges -= 2;
        }
      }
      left++;
      right--;
    }

    print('Output: ${chars.join()}');
  }
}

void main() {
  stdout.write('String: ');
  String s = stdin.readLineSync()!;

  stdout.write('K: ');
  int k = int.parse(stdin.readLineSync()!);

  Soal3 soal3 = Soal3();
  soal3.highestPalindrome(s, k);
}
