void main() {
  int result = getMin([8,0,1,5]);
  print(result);
}

int getMin(List<int> nums) {
  int swap = 0;
  int i = 0;
  for (int j = 0; j < nums.length - 1; j++) {
    for (i = 0; i < nums.length - 1 - j; i++) {
      if (nums[i] > nums[i + 1]) {
        swap = nums[i];
        nums[i] = nums[i + 1];
        nums[i + 1] = swap;
      }
    }
  }
  return nums[0];
}
