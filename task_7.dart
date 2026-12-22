import 'dart:io';

void main() {
  reverse([1,2,3,4,5,6,7,8,9,10]);
}

reverse(List<int> nums) {
  for (int i = nums.length-1; i >=0; i--) {
    stdout.write('${nums[i]} ');
  }
  
}
