void main() {
  containsValue([1, 9, 0, 5, 4, 2], 2);
}

containsValue(List<int> nums, int number) {
  bool found = false;
  for (int i = 0; i < nums.length; i++) {
    if (number == nums[i]) {
      found = true;
      break;
    }
  }
  print(found);
}
