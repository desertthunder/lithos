(** Main test suite for Lithos *)

let () = Alcotest.run "Lithos" [ "Error", Test_error.suite ]
