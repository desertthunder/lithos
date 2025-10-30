let () = Alcotest.run "Lithos" [ "Error", Test_error.suite; "IO", Test_io.suite ]
