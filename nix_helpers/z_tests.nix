let
  z = import ./z.nix;
  zz = import ./zz.nix;
in {
  test_z_merges_empty_sets = let
    empty1 = zz {} "1";
    empty2 = zz {} "2";
  in {
    expr = z [empty1 empty2];
    expected = {};
  };

  test_z_merges_two_sets = let
    set1 = zz {a = 1;} "1";
    set2 = zz {b = "asdf";} "2";
  in {
    expr = z [set1 set2];
    expected = set1.value // set2.value;
  };

  test_z_merges_three_sets = let
    set1 = zz {a = 1;} "1";
    set2 = zz {b = "asdf";} "2";
    set3 = zz {c = 2;} "3";
  in {
    expr = z [set1 set2 set3];
    expected = set1.value // set2.value // set3.value;
  };

  test_z_conflict = let
    set1 = zz {a = 1;} "1";
    set2 = zz {a = 2;} "2";
  in {
    expr = z [set1 set2];
    expectedError = {
      type = "ThrownError";
      msg = "Merge conflict between '1' and '2': 'a'";
    };
  };
}
