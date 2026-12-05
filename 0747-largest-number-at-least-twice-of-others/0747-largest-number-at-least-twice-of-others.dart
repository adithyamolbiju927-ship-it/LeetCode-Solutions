class Solution {
  int dominantIndex(List<int> nums) {
    int maxNum = nums[0];
    int secondMax = -1;
    int maxIndex = 0;

    for (int i = 1; i < nums.length; i++) {
      if (nums[i] > maxNum) {
        secondMax = maxNum;
        maxNum = nums[i];
        maxIndex = i;
      } else if (nums[i] > secondMax) {
        secondMax = nums[i];
      }
    }

    if (maxNum >= secondMax * 2) {
      return maxIndex;
    }

    return -1;
  }
}