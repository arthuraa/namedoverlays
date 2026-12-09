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

### Releasing

1. Update the version and date in `\ProvidesPackage`, in the change history
   of `namedoverlays-doc.tex`, and at the top of this file.
2. Run `l3build ctan` and upload `namedoverlays-ctan.zip` through
   <https://ctan.org/upload>.  Give the GitHub repository as the home page
   and bug tracker.

Before the first release, check that the name `namedoverlays` is still free
on CTAN and in TeX Live, and settle the command names (see below): renaming
is much harder afterwards.

### Open issues and ideas

- **Command names.** `\ol`, `\olto` and `\overlays` are short and generic;
  `\ol` in particular may clash with other packages (e.g. for "overline").
  Longer names with the short ones as opt-in aliases would be safer.  (There
  is also an unrelated CTAN package called `overlays`.)
- **Internal names.** Internals use the prefixes `\overlay@` and `\__nol_`;
  `\namedoverlays@`/`\nol@` and a registered expl3 module would be cleaner.
- **Names with formatting.** Names are expanded to build the macro names
  that store the slides, so names containing fragile or protected commands
  (e.g. `\textbf`) fail.  Plain text names are fine.
- **Error locations.** An unknown name is reported once per evaluation
  (Beamer evaluates each specification several times per slide), at
  `\end{frame}`, because Beamer reads the frame body as one argument.
  Errors in a declaration are reported when the next frame starts.
- **Steps of several slides.** Each step takes exactly one slide; there is
  no way to declare longer steps (e.g. `a=3`) or gaps.
- **Single slide numbers.** `\ol` always gives a range, so it cannot be used
  in `\pause[...]` or in arithmetic.  Expandable `\olfirst{path}` and
  `\ollast{path}` would cover this (e.g.
  `<\the\numexpr\ollast{a}+1\relax->`), and `\olafter`/`\olbefore` could
  build on them.
- **Incremental specifications.** `+`, `.` and `\pause` use Beamer's own
  counter, which knows nothing about named steps; there is no way to say
  "start `<+->` items after step `a`".
- **Frame length.** Beamer only counts slides that some specification
  uses, so steps declared at the end but never referred to produce no
  slides.  Fixing this means adding `\only<\ol{}>{}` to every frame with
  declarations, through a hook at the start of the frame body.
- **Declaring as a frame option** (`\begin{frame}[overlays={...}]`).
  `\define@key{beamerframe}{overlays}{\overlays{#1}}` works for ordinary
  frames, but `fragile` frames process their options twice, so the
  declarations would be queued twice.
- **Reuse.** There are no declarations shared by several frames, no
  references to another frame's steps, and no relative paths (inside an
  `itemize` about `first`, every reference still needs `first/...`).
