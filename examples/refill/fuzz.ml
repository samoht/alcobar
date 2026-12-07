open Alcobar

(* Two draws that together need more than the 256-octet input buffer holds:
   the second refills it while 128 octets of the first draw's refill are
   still unread. The refill must then read the 128 octets that fit. *)
let two_draws a b = check (String.length a = 128 && String.length b = 129)

let suite =
  ( "refill",
    [
      test_case "a refill past half the buffer"
        [ bytes_fixed 128; bytes_fixed 129 ]
        two_draws;
    ] )

let () = run "refill" [ suite ]
