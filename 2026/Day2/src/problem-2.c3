module aoc::year2026::day2::problem2;
import aoc::year2026::day2::shared;
import aoc::year2026::day2::debug;
import std::io;
import std::sort;
import std::collections::map;


fn void solution(InStream in, String program_name) {
  DistFromChToCh distances = shared::get_distances(shared::WAYPOINTS_SEQUENCE);
  FurthestCharsFromCh furthest = get_furthest_chars(distances);

  $if $feat(DEBUG):
    debug::print_distances(distances);
    debug::print_furthest(furthest);
  $endif

  while (try program = io::treadline(in)) {
    char c = shared::WAYPOINTS_SEQUENCE[0];
    String new_program = "";
    NumChars char_freqs = get_char_freqs(program);

    $if $feat(DEBUG):
      debug::print_char_freqs(char_freqs);
    $endif

    sz exhausted_chars = 0;
    while (exhausted_chars < char_freqs.len()) {
      foreach (next : furthest[c]!!) {  // Value is there, panic if not
        if ((char_freqs[next] ?? 0) == 0) continue;
        while (char_freqs[next]!! > 0) {  // Value is there, panic if not
          new_program = new_program.tconcat(string::tformat("%c", next));
          char_freqs.set(next, (char_freqs.get(next) ?? 1) - 1);  // Zeros by default if not present
        }
        c = next;
        exhausted_chars++;
        break;
      }
    }

    sz total_dist = shared::get_total_distance(shared::WAYPOINTS_SEQUENCE[0], new_program, distances);

    io::printfn("After re-arranging the program '%s' to '%s', the total distance travelled is %d.", program, new_program, total_dist);
  }
}

fn FurthestCharsFromCh get_furthest_chars(DistFromChToCh distances) {
  FurthestCharsFromCh furthest;
  furthest.tinit();

  foreach (src_c : shared::WAYPOINTS_SEQUENCE) {
    char[] chars = mem::temp_array(char, shared::WAYPOINTS_SEQUENCE.len);
    foreach (i, dst_c : shared::WAYPOINTS_SEQUENCE) {
      chars[i] = dst_c;
    }
    sort::quicksort(
      chars,
      fn int (char dst_a, char dst_b, DistToCh d) => (int)(d[dst_b]!! - d[dst_a]!!),  // Value is there, panic if not
      context: distances[src_c]!!  // Value is there, panic if not
    );
    furthest[src_c] = chars;
  }

  return furthest;
}

fn NumChars get_char_freqs(String program) {
  NumChars char_freqss;
  char_freqss.tinit();

  foreach (c : program) {
    char_freqss.set(c, (char_freqss.get(c) ?? 0) + 1);
  }

  return char_freqss;
}
