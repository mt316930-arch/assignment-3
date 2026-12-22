import 'dart:io';

void main() {
  getDistinctNumbers([1, 2, 3, 2, 1, 6, 3, 4, 5, 2]);
}

getDistinctNumbers(List<int> nums) {
  int swap = 0;
  List<int> distinct = [];
  for (int i = 0; i < nums.length; i++) {
    bool found = false;
    for (int j = 0; j < distinct.length; j++) {
      if (distinct[j] == nums[i]) {
        found = true;
        break;
      }
    }
    if (!found) {
      distinct.add(nums[i]);
    }
  }
  for (int j = 0; j < distinct.length - 1; j++) {
    for (int i = 0; i < distinct.length - 1 - j; i++) {
      if (distinct[i] > distinct[i + 1]) {
        swap = distinct[i];
        distinct[i] = distinct[i + 1];
        distinct[i + 1] = swap;
      }
    }
  }
  print('the number of distinct number is ${distinct.length}');
  stdout.write("the distinct numbers are : ");
  for (int i = 0; i < distinct.length; i++) {
    stdout.write("${distinct[i]} ");
  }
}
