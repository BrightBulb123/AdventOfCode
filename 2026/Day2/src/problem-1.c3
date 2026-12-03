module aoc::year2026::day2::problem1;
import aoc::year2026::day2::shared;
import aoc::year2026::day2::debug;
import std::io;
import std::collections::map;


fn void solution(InStream in, String program_name) {
  DistFromChToCh distances = shared::get_distances(shared::WAYPOINTS_SEQUENCE);

  $if $feat(DEBUG):
    debug::print_distances(distances);
  $endif

  while (try program = io::treadline(in)) {
    char c = shared::WAYPOINTS_SEQUENCE[0];
    sz total_dist = shared::get_total_distance(c, program, distances);

    io::printfn("Total distance travelled by program '%s' is %d.", program, total_dist);
  }
}
