value: name:
assert builtins.isString name; {
  inherit value;
  inherit name;
}
