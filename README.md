# namedoverlays: named overlay specifications for Beamer

Version 1.0, 2026/12/09.

Beamer overlay specifications refer to slides by number (`\item<2->`,
`\only<3>`, ...), so inserting a step in the middle of a frame means
renumbering everything after it.  The `namedoverlays` package lets you name
the steps of a frame, possibly grouped hierarchically, and refer to them by
name:

```latex
\overlays{intro, proof={base case, inductive step}, conclusion}
\begin{frame}
  \begin{itemize}
  \item<\ol{intro}-> We prove $P(n)$ for all $n$.
  \item<\ol{proof}> Proof:
    \begin{itemize}
    \item<\olto{proof/base case}{proof}> $P(0)$ holds.
    \item<\olto{proof/inductive step}{proof}> $P(n)$ implies $P(n+1)$.
    \end{itemize}
  \item<\ol{conclusion}-> Hence $P(n)$ for all $n$.
  \end{itemize}
\end{frame}
```

Slide numbers are computed from the declaration.  The declarations can also
be given as a frame option, `\begin{frame}[overlays={...}]`.  If the command
names clash with another package, package options choose other ones, as in
`\usepackage[ol=step, olto=steps]{namedoverlays}`.  See the documentation,
`namedoverlays-doc.pdf`, for details.

## Contents

- `namedoverlays.sty`: the package.
- `namedoverlays-doc.tex`, `namedoverlays-doc.pdf`: the documentation.
- `namedoverlays-example.tex`, `namedoverlays-example.pdf`: an example
  presentation.
- `README.md`: this file.

## Requirements

The Beamer class and a LaTeX kernel dated 2022/06/01 or later.

## Installation

Put `namedoverlays.sty` where TeX can find it, e.g. in
`TEXMFHOME/tex/latex/namedoverlays/`, or in the directory of your
presentation.

## License

Copyright (C) 2025-2026 Arthur Azevedo de Amorim.

This work may be distributed and/or modified under the conditions of the
LaTeX Project Public License, either version 1.3c of this license or (at your
option) any later version.  The latest version of this license is in
<https://www.latex-project.org/lppl.txt>.

This work has the LPPL maintenance status `maintained`.  The Current
Maintainer of this work is Arthur Azevedo de Amorim.

## Development

The source code is developed at
<https://github.com/arthuraa/namedoverlays>.  Please report bugs and
suggestions there.

The development sources also contain a Nix flake and an
[l3build](https://ctan.org/pkg/l3build) test suite:

- `nix develop` gives a shell with a TeX Live containing everything needed.
- `l3build check` runs the regression tests (also `nix flake check`).
  GitHub Actions runs the flake checks on Linux (x86-64 and ARM) and macOS
  for every pull request, and on `master` when the flake changes (to keep
  the dependency cache that pull requests reuse).
- `l3build save <test>` regenerates `testfiles/<test>.tlg` after an
  intended change of behaviour.  Check the diff first.
- `l3build doc` typesets the example and the documentation.
- `l3build ctan` runs the tests and builds `namedoverlays-ctan.zip` for
  upload to CTAN.

### Tests

Each test in `testfiles/*.lvt` logs, for every slide of every frame, what
`\ol` and `\olto` expand to and which overlay specifications are active;
the `.tlg` files record that output.  The helpers are in
`testfiles/support/nolhelpers.tex`.  `\SLIDE` aborts the run once a frame
passes 5 slides, since a broken overlay specification can make Beamer
produce slides forever.

Behaviour that is a known limitation rather than a bug is still recorded,
in tests marked `KNOWN LIMITATION` (for now, "unreferenced trailing leaves"
in `names`), so that changing it is a deliberate decision.

The package detects frames through LaTeX command hooks on Beamer internals
(`\beamer@doseveralframes`, `\beamer@autobreakframe`,
`\beamer@article@startframe`, `\beamer@endframe`, and
`\beamer@againname`).  The `frameid`, `againframe` and `article` tests
fail if a Beamer update changes them.
