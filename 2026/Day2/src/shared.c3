module aoc::year2026::day2::shared;
import std::io;
import std::collections::map;


alias DistToCh = HashMap{char, sz};
alias DistFromChToCh = HashMap{char, DistToCh};  // dist['a']['b'] => robot at 'a' wants dist. 'a' -> (next) 'b'
alias FurthestCharsFromCh = HashMap{char, char[]};  // furthest['a'] = { b, c, ... } => dist(a, b) >= dist(a, c) >= ...
alias NumChars = HashMap{char, sz};  // char_freqss[a] = n => there are n occurrences of 'a' left in the string


const String WAYPOINTS_SEQUENCE = "roygbv";


fn DistFromChToCh get_distances(String chars) {
  DistFromChToCh distances;
  distances.tinit();

  foreach (at, src_c : chars) {
    DistToCh distances_from_c;
    distances_from_c.tinit();

    foreach (to, dst_c : chars) {
      if (at == 0) {
        distances_from_c[dst_c] = ((to + chars.len - 1) % chars.len) + 1;
      } else if (to == 0) {
        distances_from_c[dst_c] = chars.len - at;
      } else {
        distances_from_c[dst_c] = distances[chars[at - 1]][chars[to - 1]]!!;  // Value is there, panic if not
      }
    }

    distances[src_c] = distances_from_c;
  }

  return distances;
}

fn sz get_total_distance(char start, String program, DistFromChToCh distances) {
  char c = start;
  sz total_dist = 0;
  foreach (next_c : program) {
    total_dist += distances[c][next_c]!!;  // Value is there, panic if not
    c = next_c;
  }

  return total_dist;
}
