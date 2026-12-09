Named Overlays for Beamer
-------------------------

This package allows naming Beamer overlays.  Hierarchical overlays are
supported.  See the file `test.tex` for a few examples.

Development
-----------

`nix develop` gives a shell with a TeX Live containing everything needed.
Run the regression tests with `l3build check` (or `nix flake check`).  The
`testfiles/issue-*` tests record the current (incorrect) behaviour of known
issues.
