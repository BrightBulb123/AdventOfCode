module aoc::year2026::day1::debug;
import std::io;
import std::collections::map;
import std::collections::list;

macro void print_hashmap(HashMap{int, int} counts) @feat(DEBUG) {
  io::printfn("HashMap is: %s", counts);
}

macro void print_intlist(List{int}[] buckets) @feat(DEBUG) {
  foreach (i, freq_bucket : buckets) {
    io::printf("Things that appear %d times: [", i);
    foreach (j, n : l) {
      io::printf("%d", n);
      if (j < l.len() - 1) {
        io::print(", ");
      }
    }
    io::printn("]");
  }
}
