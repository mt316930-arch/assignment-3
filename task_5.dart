void main() {
  assignGrades([40,55,70,58]);
}

assignGrades(List<int> nums) {
  int max = nums[0];
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] >= max) {
      max = nums[i];
    }
  }
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] >= max - 10) {
      print("student ${i + 1} score is ${nums[i]} and grade is A");
    }else if(nums[i]>=max-20){
      print("student ${i + 1} score is ${nums[i]} and grade is B");
    }else if(nums[i]>=max-30){
      print("student ${i + 1} score is ${nums[i]} and grade is C");
    }else if(nums[i]>=max-40){
      print("student ${i + 1} score is ${nums[i]} and grade is D");
    }else{
      print("student ${i + 1} score is ${nums[i]} and grade is F");
    }
  }
}
