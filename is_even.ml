let is_even n = n mod 2 = 0

let () =
  Printf.printf "Testing is_even function:\n";
  Printf.printf "is_even 4 = %b\n" (is_even 4);
  Printf.printf "is_even 7 = %b\n" (is_even 7);
  Printf.printf "is_even 0 = %b\n" (is_even 0);
  Printf.printf "is_even (-2) = %b\n" (is_even (-2));
  Printf.printf "is_even (-3) = %b\n" (is_even (-3))