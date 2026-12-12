class Solution {
  final List<List<int>> res = [];
  Map<int, int> m = {};
  List<List<int>> permuteUnique(List<int> nums) {
    for (final num in nums) {
        if (!m.containsKey(num)) {
            m[num] = 1;
        } else {
            m[num] = m[num]! + 1;
        }
    }
    backtrack([], nums, m);
    return res;
  }

  void backtrack(List<int> cur, List<int> nums, Map<int, int> m) {
      if (cur.length == nums.length) {
          res.add(List.from(cur));
          return;
      }

      for (final n in m.keys) {
          if (m[n]! > 0) {
            cur.add(n);
            m[n] = m[n]! - 1;
            backtrack(cur, nums, m);
            cur.removeLast();
            m[n] = m[n]! + 1;
          }
      }
  }
}