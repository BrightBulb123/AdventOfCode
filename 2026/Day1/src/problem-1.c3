module aoc::year2026::day1::problem1;
import aoc::year2026::day1::shared;
import aoc::year2026::day1::debug;
import std::io;
import std::collections::map;
import std::collections::list;


fn void? solution(File f, String program_name) {
  HashMap{int, int} counts = shared::get_freq_map(f, program_name);

  // Bucket Sort, where the index in the array represents the frequency of the items in that spot
  List{int}[] buckets = shared::fill_buckets(counts);


  $if $feat(DEBUG):
    debug::print_hashmap(counts);
    debug::print_intlist(buckets);
  $endif


  List{int}? results = get_top_k_freq_elems(buckets);
  if (catch reason = results) {
    io::eprintfn(
      "%s: tried getting top %d frequencies from %s, but less than %d frequencies found!",
      program_name,
      shared::K,
      buckets,
      shared::K
    );
    return reason~;
  }

  int[] arr_results = results.to_array(tmem);
  int result        = array::@product(arr_results);
  io::printfn("%s: The result is %d.", program_name, result);
}

fn List{int}? get_top_k_freq_elems(List{int}[] buckets) {
  List{int} results;
  results.tinit();

  foreach_r (freq_bucket : buckets) {
    foreach (n : freq_bucket) {
      results.push(n);
      if (results.len() == shared::K) {
        return results;
      }
    }
  }

  return shared::LESS_THAN_K_FREQS~;
}
