sets: let
  count = builtins.length sets;

  f_merge = accumulation: item: accumulation // item.value;

  f_valueOf = item: item.value or {};

  f_getConflicts = a: b: let
    a_conflicts = builtins.attrNames (builtins.intersectAttrs (f_valueOf a) (f_valueOf b));
  in
    if a_conflicts != []
    then
      throw ''
        Merge conflict between '${a.name}' and '${b.name}': '${(builtins.concatStringsSep ", " a_conflicts)}'
      ''
    else [];

  f_getElementsAfterIndex = after: builtins.genList (index: builtins.elemAt sets (index + after + 1)) (count - after - 1);

  f_checkIndex = index: let
    current = builtins.elemAt sets index;
    rest = f_getElementsAfterIndex index;
    f_check = compareTo: f_getConflicts current compareTo;
  in
    map f_check rest;

  a_checks = builtins.genList f_checkIndex count;
  a_merged = builtins.foldl' f_merge {} sets;
in
  builtins.deepSeq a_checks a_merged
