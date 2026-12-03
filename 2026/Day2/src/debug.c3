module aoc::year2026::day2::debug @feat(DEBUG);
import aoc::year2026::day2::shared;
import std::io;
import std::core::string;
import std::collections::map;


macro void print_distances(DistFromChToCh distances) {
  io::printn("\nDEBUG: Table shows the distances from row `src` to column `dst`.\n");
  io::print("    ");
  foreach (c : shared::WAYPOINTS_SEQUENCE) io::printf("%-3c", c);
  io::print("\n\n");

  foreach_r (src_c : shared::WAYPOINTS_SEQUENCE) {
    io::printf("%c   ", src_c);
    foreach (dst_c : shared::WAYPOINTS_SEQUENCE) {
      io::printf("%-3d", distances[src_c][dst_c])!!;  // Value is there, panic if not
    }
    io::print("\n");
  }
}

macro void print_furthest(FurthestCharsFromCh furthest) {
  io::printn(
    "\nDEBUG: `src: [a, b, ...]` shows the characters away from `src` in descending order of distance from `src`."
  );

  io::printn("{");
  furthest.@each(; char src, char[] dests) {
    io::printf("  %c: [ ", src);
    foreach (i, c : dests) {
      io::printf("%c", c);
      if (i < dests.len - 1) io::print(", ");
    }
    io::printn("]");
  };
  io::printn("}");
}

macro void print_char_freqs(NumChars char_freqss) {
  io::print("Occurences left in program: { ");
  char_freqss.@each(; char c, sz num) {
    io::printf("%c: %d, ", c, num);
  };
  io::printn("}");
}
