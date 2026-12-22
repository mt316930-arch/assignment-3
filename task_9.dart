void main() {
  countGeneral([1,2,3,1,3,6]);
}

countGeneral(List<int> nums) {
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
  for (int i = 0; i < distinct.length; i++) {
    int count = 0;
    for (int j = 0; j < nums.length; j++) {
      if (distinct[i] == nums[j]) {
        count++;
      }
    }
    print("${distinct[i]} -> $count");
  }
}
