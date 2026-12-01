module aoc::year2026::day1;
import std::io;

fn int main(String[] args) {
  if (args.len < 3) {
    io::eprintfn("USAGE: %s <problem-number> <input-file>", args[0]);
    return 2;
  }

  String filepath = args[2];
  File? f         = file::open(filepath, "r");
  if (catch reason = f) {
    io::eprintfn("%s: couldn't open %s - %s", args[0], filepath, reason);
    return 1;
  }
  defer (void)f.close();

  int? prob_num = args[1].to_int();
  if (catch reason = prob_num) {
    io::eprintfn("%s: cannot convert '%s' to an integer!", args[0], args[1]);
    return 1;
  }

  switch (prob_num) {
    case 1: (void)problem1::solution(f, args[0]);
    case 2: (void)problem2::solution(f, args[0]);
    default: io::printfn("%s: please enter a problem number of either 1 or 2!", args[0]); return 1;
  }

  return 0;
}
