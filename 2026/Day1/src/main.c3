module aoc::year2026::day1;
import std::io;

fn int main(String[] args) {
  String program_name = args[0];
  if (args.len < 3) {
    io::eprintfn("USAGE: %s <problem-number> <input-file (or - for stdin)>", program_name);
    return 2;
  }

  String filepath = args[2];
  File? handle;
  defer (void)handle.close();
  InStream? stream_handle = get_input_stream(filepath, &handle, program_name);
  if (catch reason = stream_handle) return 1;

  int? prob_num = args[1].to_int();
  if (catch reason = prob_num) {
    io::eprintfn("%s: cannot convert '%s' to an integer!", program_name, args[1]);
    return 1;
  }

  switch (prob_num) {
    case 1: (void)problem1::solution(stream_handle, program_name);
    case 2: (void)problem2::solution(stream_handle, program_name);
    default: io::printfn("%s: please enter a problem number of either 1 or 2!", program_name); return 1;
  }

  return 0;
}


fn InStream? get_input_stream(String filepath, File* handle, String program_name) {
  if (filepath == "-") return io::stdin();

  File? opened = file::open(filepath, "r");
  if (catch reason = opened) {
    io::eprintfn("%s: couldn't open %s - %s", program_name, filepath, reason);
    return reason~;
  }
  *handle = opened;  // A File* is an InStream

  return handle;
}
