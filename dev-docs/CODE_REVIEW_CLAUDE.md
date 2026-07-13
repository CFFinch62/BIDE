## Status: Phases 1–3 applied (2026-07-13)

All bugs in Part 1 (1a–1j) are fixed, `tests/test_interpreter.py` and
`tests/test_sleep_inkey_simple.py` are now real pytest tests (no more
accumulator-object or return-value-based "tests" that silently no-op under
pytest), and the Part 3 hygiene items are done (`.gitignore` added, `.pyc`
files untracked, `basic_interpreter/testing/` deleted, `scat_integration`
import made lazy/optional). Full suite: `106 passed` under `pytest tests/`.
Also fixed a bug found *while* applying 1b, not in the original write-up:
a bare statement-level call like `Greet("World")` (no `CALL` keyword, not
inside an expression) was being routed into `assignment_stmt`, which parsed
the `(...)` as array-index syntax and then raised `"Expected ="` when no `=`
followed — `parser_statements.py`'s `assignment_stmt` now falls back to a
`FUNCTION_CALL` node when it sees indices but no `=`. Phase 4 (renaming
`interpreter_new.py`/`parser_new.py`, replacing the subprocess-based
interactive-run mechanism) was left alone as planned — optional polish, not
urgent, not done in this pass.

## Update: SCAT integration removed (2026-07-13)

Per request, SCAT was decoupled entirely rather than just made optional.
Removed `scat_integration.py`, the `_load_scat_analysis_dialog` lazy loader,
the "Code Analysis (SCAT)" Tools-menu action, the `show_scat_analysis`
method, and the now-empty Tools menu itself from `gui/main_window.py`. The
"fragile `scat_integration` import" and "replace with QThread, matching
SCATAnalysisThread" findings below are now moot - there's nothing left to
fix or improve, the dependency is gone. Verified: full test suite still
passes, and the GUI still constructs and shows cleanly (offscreen smoke
test) with no SCAT references remaining anywhere in the codebase.

# BIDE Code Review (Claude) — Findings and Cleanup Plan

Independent review, done by reading the source directly (not a generic pass) and
cross-checking against two things you already had: `dev-docs/CLEANUP_REVIEW.md`
(GitHub Copilot's review) and `../LANGUAGES/FragBASIC`, the standalone interpreter
you built using BIDE as a reference. FragBASIC turned out to be extremely useful
as a second data point — where it diverges from BIDE, it's almost always because
a real bug got found and fixed during the port. Several of those fixes are
confirmed below by actually running BIDE's own test script.

## Executive summary

The Copilot review's structural instincts were partly right (GUI import coupling,
no test discipline) but it misdiagnosed the two files it called dead code, and
its "likely bugs" in control flow / arrays were speculation — it never ran
anything. The real, confirmed bugs are different and more serious: **user-defined
FUNCTIONs and CALL statements are broken in most realistic programs**, plus a
handful of smaller correctness bugs. All of this is independently confirmed by
running `tests/test_interpreter.py` directly (not under pytest — see below) and by
diffing against FragBASIC's fixes.

Bottom line: worth cleaning up. The core language engine is fundamentally sound
and the mixin architecture is fine — FragBASIC kept the same structure and just
fixed bugs in it. The path is: fix the confirmed bugs (cheap, high value), fix the
test harness so it actually catches regressions, then do the structural/dead-code
cleanup.

## Part 1: Confirmed bugs (verified by reading code and/or running it)

### 1a. User-defined FUNCTIONs are unreachable unless named in ALL CAPS

`interpreter_core.py` stores definitions by literal case:
```python
self.subs[node.name] = node          # collect_definitions
self.functions[node.name] = node
```
but every call site uppercases before lookup:
```python
func_name = node.name.upper()        # interpreter_functions.py:19
if func_name in self.functions:
```
So `FUNCTION Add(a, b)` is stored under key `"Add"`, but `Add(3, 4)` looks up
`"ADD"` — never found. Confirmed by running the interpreter directly:
```
SUB Test; PRINT "In sub"; END SUB; Test  →  Unknown function: TEST
```
FragBASIC's fix: uppercase the key at *definition* time too
(`interpreter_core.py`), so storage and lookup agree.

### 1b. Calling a FUNCTION without a bare-word/array disambiguation is broken

`parser_core.py:277-280` has a comment that gives away the bug:
```python
else:
    # Could be array access or user-defined function
    # We'll treat it as array access for now and let the interpreter decide
    return Node(NodeType.VAR_ACCESS, name=name, nodes=args, line_num=line_num)
```
The interpreter never actually does that deciding — `visit_var_access` in
`interpreter_core.py` just calls `visit_array` whenever `node.nodes` is
non-empty. Confirmed by running the interpreter:
```
FUNCTION Add(a, b); Add = a + b; END FUNCTION; PRINT Add(3, 4)
  → Array Add not defined
```
Any user FUNCTION called with `Name(args)` syntax — the only syntax BASIC
programmers actually use — fails. FragBASIC's fix, in `visit_var_access`:
check `self.functions`/`self.subs` (uppercased) before falling back to array
access.

### 1c. `CALL` statement is completely unimplemented

The parser happily builds `Node(NodeType.CALL, ...)` in `parser_statements.py`
(`call_stmt`), but grep confirms **no `visit_call` method exists anywhere** in
`basic_interpreter/core/*.py`. Every `CALL Sub(args)` statement hits
`no_visit_method` and raises `"No visit_call method defined"`. This is a
complete, silent gap — not a partial bug. FragBASIC added
`visit_call` in `interpreter_functions.py`.

Combined, 1a–1c mean: **the only way to successfully call a user SUB in BIDE
today is by writing its name in the call site with the *exact same case* used
at its definition, and never using the `CALL` keyword.** FUNCTIONs used in
expressions are broken unconditionally. This is almost certainly the single
highest-value fix available.

### 1d. `PRINT` trailing-newline logic is wrong for semicolon-separated items

`interpreter_io.py`:
```python
if (not hasattr(node, 'separators') or not node.separators or
        node.separators[-1] != TokenType.SEMICOLON):
    output += "\n"
```
This checks whether the *last inter-item separator* is a semicolon, not
whether there's a *trailing* semicolon after the final item. `PRINT 1; 2; 3`
has semicolons only between items (none after `3`), so it should print a
newline — but `separators[-1]` is still a semicolon (the one between `2` and
`3`), so the newline gets suppressed. Confirmed:
```
PRINT 1; 2; 3   → prints "1 2 3" with NO trailing newline (wrong)
```
Needs its own `trailing_separator` flag distinct from the inter-item
separator list, rather than overloading the same list.

### 1e. Lexer off-by-one on line numbers for tokens ending at end-of-line

`lexer.py`'s `advance()` bumped `line_num` when *landing on* `\n`, rather than
when *stepping past* it. A multi-char token (number/identifier) whose final
`advance()` call lands the cursor on the following `\n` gets tagged with the
next line's number instead of its own. Subtle, but it corrupts error messages
and any future GOSUB/error-line reporting for tokens at end-of-line.
FragBASIC's fix: bump `line_num` at the top of `advance()`, keyed off the
character being left, not the one being entered.

### 1f. `CLNG` truncates instead of rounding

`interpreter_functions.py`: `CLNG` does `int(val)` (truncate). Classic BASIC
`CLNG` rounds. Confirmed: `CLNG(3.7)` → `3`, should be `4`. (`CINT` next to it
does this correctly with `int(round(val))` — `CLNG` was likely copy-pasted
without updating the rounding.)

### 1g. `STR$` doesn't normalize whole-number floats

`STR$(42)` → `" 42.0"` instead of `" 42"`. `Variable.__str__` has whole-number
float formatting logic; `STR$`'s own implementation doesn't reuse it.

### 1h. `VAL` doesn't parse a numeric prefix

`VAL("123abc")` returns `0`; classic BASIC `VAL` parses the longest valid
numeric prefix and returns `123`. Current implementation does a single
`float()`/`int()` try/except over the whole string.

### 1i. `INKEY$` is a permanent stub

Both `visit_var_access` and the built-in function path return a hardcoded
`""` with a comment claiming this is intentional ("avoid blocking... for
educational purposes"). It's not a design choice worth keeping — it means
`INKEY$` can never do anything, in an interpreter that otherwise supports
interactive input. FragBASIC replaced this with `platform_io.py`, a small,
honestly-documented best-effort non-blocking read (real non-blocking on
Windows via `msvcrt`, buffer-check via `select` on POSIX, empty string on any
failure). Straightforward to port back.

### 1j. `CLS` and other screen-control keywords are unimplemented

Test run: `CLS; PRINT "Cleared"` → `Unknown function: CLS`. If BIDE intends to
support any console-control statements (mentioned in test file expectations),
they don't currently exist. Either implement them or remove the dangling test
expectations — right now the gap is silent (no NotImplemented, just "unknown
function", indistinguishable from a typo).

## Part 2: The test suite is not actually running

`tests/test_interpreter.py` is a **hand-rolled test harness** (a `TestResult`
accumulator object passed manually into functions, run from a `main()` at the
bottom via `if __name__ == "__main__"`), not real pytest tests — but it's named
`test_*` and lives in `tests/`, so pytest auto-discovers it and tries to call
each `test_xxx(result)` function as if `result` were a fixture:

```
ERROR tests/test_interpreter.py::test_basic_arithmetic
fixture 'result' not found
```

Running `pytest tests/` today reports **"6 passed... 20 errors"** — 20 of 26
test functions in this file never execute at all, they just error out of
fixture resolution, and CI/`pytest` output makes that look like collection
noise rather than "most of the test suite doesn't run." Running the file
directly (`python3 tests/test_interpreter.py`) is what actually exercises the
interpreter, and that's how items 1a–1j above were confirmed: **85/103
assertions pass, 18 fail**, and the failures are exactly the bugs listed in
Part 1 (plus a couple of test-expectations that look stale, e.g. asserting
`INPUT` shouldn't print BASIC's standard `? ` prompt — that's the test being
wrong, not the interpreter).

There is also a second, diverged, unmaintained copy of this same file at
`basic_interpreter/testing/test_interpreter.py` (432 lines vs. 568 in the real
one) — see Part 3.

**This is worth fixing before anything else.** Convert these into real
`assert`-based pytest tests (or at minimum wire `result` as a fixture / drop
the accumulator pattern), so that every future change gets checked
automatically instead of requiring someone to remember to run the script by
hand.

## Part 3: Dead code / packaging hygiene

- **`basic_interpreter/testing/`** (6 files: `debug_arrays.py`,
  `debug_do_loop.py`, `debug_for_loop.py`, `debug_while_loop.py`,
  `test_2d_arrays.py`, `test_interpreter.py`) has no `__init__.py`, is not
  imported anywhere, and would be shipped as part of the installable package
  if BIDE is ever packaged (matches the Copilot review's packaging concern,
  but with a concrete culprit). `test_interpreter.py` here is a stale fork of
  the real `tests/test_interpreter.py`. Recommend: delete the `debug_*.py`
  ad hoc scripts outright (their job is done — the bugs they were written to
  chase are now understood), and delete this whole directory once anything
  uniquely useful in `test_2d_arrays.py` is merged into `tests/`.

- **44 `.pyc` files are tracked in git**, and there is **no `.gitignore`
  anywhere in the repo** (checked at both the BIDE root and the monorepo
  root). Every `__pycache__/*.pyc` under `basic_interpreter/` is committed.
  Trivial, high-value fix: add a `.gitignore` (`__pycache__/`, `*.pyc`,
  `.venv/`) and `git rm --cached` the tracked bytecode.

- **`interpreter_new.py` / `parser_new.py` are *not* dead code** — contrary to
  Copilot's finding #5. They're the actual composition root: `core/__init__.py`
  imports `Parser`/`Interpreter` from these files, and they're what combines
  all the mixins into the classes everything else uses. FragBASIC's
  `interpreter.py`/`parser.py` (just renamed, not restructured) confirms this —
  it kept the identical pattern. The only real issue is the `_new` naming,
  which is a leftover from whatever they replaced; a rename to `interpreter.py`
  / `parser.py` (as FragBASIC already did) is cosmetic but removes a
  legitimately confusing signal ("new" implies there's an "old" still lurking,
  and there isn't).

- **`scat_integration.py`** is imported from `gui/main_window.py` as a bare
  top-level import (`from scat_integration import SCATAnalysisDialog`, not a
  relative import), which only resolves because `main_window.py` itself
  mutates `sys.path` at module-import time (`sys.path.insert(0,
  str(Path(__file__).parent.parent.parent))`, line 21). This is fragile
  (works only when BIDE is run from a layout where `scat_integration.py` sits
  next to the repo root) and is exactly the kind of import-time side effect
  that made the GUI un-importable in the first place (Copilot's finding #1,
  now partly fixed). Recommend making this a proper relative import or an
  optional plugin lookup, not a path hack.

- **`gui/main_window.py`: interactive "Run" spawns a whole second Python
  process by generating Python source as an f-string** (`_create_basic_simulation_script`,
  ~90 lines of templated code) and shelling out to `python3 <tempfile>` via
  `QProcess`, purely to get non-blocking `input()`. It does correctly re-import
  the real `basic_interpreter.core` inside that subprocess (so it's not a
  duplicated interpreter), but it's a heavy, fragile mechanism: depends on
  `python3` being on `PATH`, writes two temp files per run, and re-derives
  `sys.path` a third time (independently of the two path hacks above). A
  thread-based approach (`QThread` + a queue for input, which the codebase
  already uses elsewhere for `SCATAnalysisThread`) would remove an entire
  subprocess boundary. Not urgent, but worth doing during the IDE-layer pass.

- Duplicate `'INKEY$'` entry in `lexer.py`'s `KEYWORDS` list (appears once in
  the main keyword block, once again in "Built-in functions that can be
  called without parentheses"). Harmless (list membership check), but should
  be de-duplicated.

- A few bare `except:` clauses (`parser_statements.py:191`,
  `interpreter_core.py:96`, `interpreter_functions.py:229`,
  `gui/project_manager.py:200`, `gui/main_window.py:926`) that swallow
  everything including `KeyboardInterrupt`/`SystemExit`. FragBASIC narrowed
  these to `except Exception:`. Cheap, mechanical fix.

## Part 4: Where the Copilot review was right, wrong, or unverified

| Copilot claim | Verdict |
|---|---|
| GUI imports break CLI usage | **Right**, and already partially fixed in your working tree (`basic_interpreter/__init__.py` now catches the GUI import failure). Good change, keep it. |
| Mixins have "unclear ownership" | **Not borne out.** FragBASIC kept the exact same mixin split and it works fine once the actual bugs (Part 1) are fixed. The mixin boundaries (core/expressions/control/functions/io) are sensible; don't rearchitect this. |
| Control flow is "likely fragile," needs regression tests | **Half right.** The control-flow *logic itself* (FOR/WHILE/DO/GOSUB) is essentially identical between BIDE and FragBASIC — no bugs found there in this review. But the claim that it's undertested is correct, and made concrete by Part 2. |
| Array handling is "inconsistent," dict vs list-like | **Not what's actually wrong.** The real bug is that the *parser* can't distinguish an array reference from a no-CALL function call (1b) — it's a name-resolution bug, not an array-storage bug. Array storage itself (flat list computed from dimensions) is consistent throughout. |
| `interpreter_new.py`/`parser_new.py` are "conceptually redundant" wrapper modules to remove | **Wrong.** They're the composition root, actively used by every import of `Parser`/`Interpreter`. See Part 3. |
| Recommends CLI entry point | Already done in your working tree (`basic_interpreter/cli.py`, untracked). Reasonable, small, no issues found in it. |

## Suggested phased plan

**Phase 0 — land what's already staged.** The lazy GUI import in
`basic_interpreter/__init__.py` and the new `cli.py`/`tests/test_basic_imports.py`/
`tests/test_cli_runner.py` are good, low-risk, and already sitting uncommitted
in your working tree. Commit them first so later phases have a clean base.

**Phase 1 — fix the confirmed interpreter bugs (Part 1).** This is the highest
value work and it's mostly small, localized diffs — FragBASIC already contains
working reference fixes for 1a, 1b, 1c, 1e, 1i, so this is largely a port, not
new design work. Budget more care for 1d (print separators) and 1f–1h (small
built-in function fixes) since those don't have a ready-made fix to copy.

**Phase 2 — fix the test harness (Part 2).** Convert
`tests/test_interpreter.py`'s accumulator-style functions into real
`assert`-based pytest tests so `pytest tests/` actually exercises all 103
assertions instead of silently erroring out of 20 of them. Do this *after*
Phase 1 so the failing assertions you fix along the way become the regression
tests, rather than writing tests twice.

**Phase 3 — dead code and hygiene (Part 3).** Add `.gitignore`, untrack the
`.pyc` files, delete `basic_interpreter/testing/`, fix the `scat_integration`
import path, tidy bare excepts, dedupe the `INKEY$` keyword entry. Low risk,
do in one pass.

**Phase 4 — optional polish.** Rename `interpreter_new.py`/`parser_new.py` to
drop the `_new` suffix (cosmetic; FragBASIC already did this). Consider
replacing the subprocess-based interactive-run mechanism in `main_window.py`
with the `QThread` pattern already used for SCAT analysis. Neither is urgent.

## A note on FragBASIC as an ongoing resource

Since FragBASIC was built by re-deriving BIDE's interpreter and fixing bugs
along the way, it's now a genuinely useful oracle for BIDE cleanup: anywhere
the two diverge in the core language files is either an intentional
GUI-vs-CLI difference (fine) or a bug that got caught during the port (fix
it). The diffs in this review (interpreter_core.py, interpreter_functions.py,
lexer.py) were all obtained this way and are worth re-checking if FragBASIC
gets further fixes later — this review only covers the shared `core/`
interpreter/parser files, not GUI-equivalent code (FragBASIC has none).
