class Solution {
  int countSegments(String s) {
    return s.trim().isEmpty ? 0 : s.trim().split(RegExp(r'\s+')).length;
  }
}
