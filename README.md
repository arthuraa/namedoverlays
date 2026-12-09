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

Slide numbers are computed from the declaration.  See the documentation,
`namedoverlays-doc.pdf`, for details.

## Contents

- `namedoverlays.sty`: the package.
- `namedoverlays-doc.tex`, `namedoverlays-doc.pdf`: the documentation.
- `namedoverlays-example.tex`, `namedoverlays-example.pdf`: an example
  presentation.
- `README.md`: this file.

## Requirements

The Beamer class and a LaTeX kernel dated 2021/06/01 or later.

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
- `l3build doc` typesets the example and the documentation.
- `l3build ctan` runs the tests and builds `namedoverlays-ctan.zip` for
  upload to CTAN.
