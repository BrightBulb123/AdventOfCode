module aoc::year2026::day2::problem1;
import std::io;
import std::collections::map;


alias DistToCh = HashMap{char, sz};
alias DistFromChToCh = HashMap{char, DistToCh};  // dist['a']['b'] => robot at 'a' wants dist. 'a' -> (next) 'b'

fn void solution(InStream in, String program_name) {
  DistFromChToCh distances = fill_distances("roygbv");

  while (try program = io::treadline(in)) {
    char c = 'r';
    sz total_dist = 0;
    foreach (next_c : program) {
      total_dist += distances[c][next_c]!!;  // Value is there, panic if not
      c = next_c;
    }

    io::printfn("Total distance travelled by program '%s' is %d.", program, total_dist);
  }
}

fn DistFromChToCh fill_distances(String chars) {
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
