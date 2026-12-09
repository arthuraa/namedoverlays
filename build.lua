-- l3build configuration for namedoverlays.
-- Run the test suite with `l3build check` (e.g. inside `nix develop`).
module = "namedoverlays"

sourcefiles  = {"namedoverlays.sty"}
installfiles = {"namedoverlays.sty"}

testfiledir  = "testfiles"
checkengines = {"pdftex"}
stdengine    = "pdftex"
checkruns    = 1
