void main() {
  analyzeScore([8,5,1,3]);
}

analyzeScore(List<int> nums) {
  int above = 0;
  int below = 0;
  int equal = 0;
  int sum = 0;
  for (int i = 0; i < nums.length; i++) {
    sum += nums[i];
  }
  double avg = sum / nums.length;
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] > avg) {
      above++;
    } else if (nums[i] < avg) {
      below++;
    } else {
      equal++;
    }
  }
  print("Above average:$above");
  print("Below average:$below");
  print("Equal average:$equal");
}
