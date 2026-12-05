class Solution {
  int surfaceArea(List<List<int>> grid) {
    int area = 0;
    int n = grid.length;

    for (int i = 0; i < n; i++) {
      for (int j = 0; j < n; j++) {
        int h = grid[i][j];

        if (h > 0) {
          area += 2 + (4 * h);

          if (i > 0) {
            area -= 2 * (h < grid[i - 1][j] ? h : grid[i - 1][j]);
          }

          if (j > 0) {
            area -= 2 * (h < grid[i][j - 1] ? h : grid[i][j - 1]);
          }
        }
      }
    }

    return area;
  }
}