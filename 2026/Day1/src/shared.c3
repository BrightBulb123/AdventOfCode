module aoc::year2026::day1::shared;
import std::io;
import std::collections::map;
import std::collections::list;


excuse LESS_THAN_K_FREQS;

const sz K = 3;


fn HashMap{int, int} get_freq_map(InStream in, String program_name) {
  HashMap{int, int} counts;
  counts.tinit();

  // Count frequencies
  while (try line = io::treadline(in)) {
    int? num = line.to_int();
    if (catch reason = num) {
      io::eprintfn("%s: cannot convert '%s' to an integer!", program_name, line);
      continue;
    }
    counts.set(num, (counts.get(num) ?? 0) + 1);
  }

  return counts;
}

fn List{int}[] fill_buckets(HashMap{int, int} counts) {
  List{int}[] buckets = mem::temp_array(List{int}, counts.len() + 1);
  foreach (b : buckets) {
    b.tinit();
  }

  foreach (e : counts.iter()) {
    buckets[e.value].push(e.key);
  }

  return buckets;
}