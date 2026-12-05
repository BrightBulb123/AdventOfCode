module aoc::year2026::day3::problem1;
import aoc::year2026::day3::shared;
import aoc::year2026::day3::debug;
import std::io;
import std::collections::list;
import std::collections::map;
import std::math;


alias XIndices = List{sz};

const char SQUARE_CHAR = '#';


fn void solution(InStream in, String program_name) {
  HashMap{sz, XIndices} vertices;  // vertices[r] = [c1, c2] => {(c1, r), (c2, r)} are coords of SQUARE_CHAR
  vertices.tinit();

  sz x, y;
  while (try line = io::treadline(in)) {
    x = 0;
    XIndices xs;
    xs.tinit();

    foreach (c : line) {
      if (c == SQUARE_CHAR) xs.push(x);
      x++;
    }
    vertices[y] = xs;
    y++;
  }

  $if $feat(DEBUG):
    io::printfn("Vertices found at:\n  %s", vertices);
  $endif

  sz num_squares = 0;

  for (sz r = 0; r < y; r++) {
    XIndices xs = vertices[r]!!;  // Value is there, panic if not
    for (sz i = 0; i < xs.len() - 1; i++) {  // Don't check horizontally further when reached last element
      sz c = xs[i];
      sz[] others_in_same_row = xs.array_view()[(i + 1)..];
      foreach (other : others_in_same_row) {
        sz dist = other - c;  // other > c => dist > 0 due to order of traversal of input file
        if (r + dist > vertices.len()) continue;

        XIndices? other_row_to_check = vertices[r + dist];
        if (catch reason = other_row_to_check) continue;

        if (other_row_to_check.contains(c) && other_row_to_check.contains(other)) num_squares++;
      }
    }
  }

  io::printf("Number of squares found in input map: %d.", num_squares);
}
