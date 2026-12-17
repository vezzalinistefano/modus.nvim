# modus.nvim — development log

How this colorscheme was built, what went wrong, and why each decision was made.
Built on 2026-12-17 in one session (~11:50–15:10).

## Setup

**Goal:** a modern Lua Neovim colorscheme that ports
[Modus themes](https://protesilaos.com/emacs/modus-themes) by Protesilaos Stavrou.
Modus is built around legibility: main text meets WCAG AAA (7:1) contrast.

**Team:**

| Role | Who | Owned |
|---|---|---|
| Orchestrator | Claude (Opus 5.5) | core loader, palette resolver, config, `colors/`, `plugin/`, tests, contract, verification, this log |
| `palettes` | opencode + DeepSeek V4.1 Flash | `lua/modus/palettes/`, `tools/`, `extras/` |
| `editor` | opencode + DeepSeek V4.1 Flash | `groups/{editor,syntax,diagnostics,lsp}.lua` |
| `plugins` | opencode + DeepSeek V4.1 Flash | `groups/treesitter.lua`, `groups/plugins/*`, `terminal.lua`, `lua/lualine/` |

The workers ran in named [herdr](https://herdr.dev) panes beside the orchestrator, so their
work was visible live. The model was pinned in a project-local `opencode.json`.

**Decision: write a contract before running anything in parallel.** `SPEC.md` defines
file ownership, the palette file format, the group-module signature
(`function(c, opts) -> { Group = spec }`) and the check that must pass. With no shared
files and one written format, three workers could run at once without editing the same file.

**Decision: make the palette strict.** `palette.lua` resolves every colour and semantic
mapping to hex, then wraps the result in a metatable that **raises an error on unknown
keys**. A worker typing `c.bg_hilight` instead of `c.bg_hl_line` gets a loud error, not a
silent `nil` that renders as "no colour". This caught typos the whole session.

## Timeline

| Time | Commit | What |
|---|---|---|
| 11:57 | `ae2178f` | Core: loader, palette resolver, config, 9 `colors/*.lua`, `SPEC.md`, smoke test |
| 11:59 | `7be5146` | SPEC corrected after discovering the upstream v5 layout (problem 1) |
| 12:01 | `f093d19` | Workers switched to auto-approve (problem 2) |
| 12:08 | `664de80` | First full build: palettes, ~1370 groups, 22 plugin modules, terminal colours |
| 14:53 | `ccfe036` | WCAG contrast audit added as a test |
| 14:53 | `802317a` | `:Modus` command |
| 15:04 | `a9df1a7` | Faithfulness pass on core groups against upstream Emacs faces |
| 15:04 | `481b55d` | Plugin group-name audit, lualine theme, contrast fixes |
| 15:04 | `b10edb7` | Generated extras for 7 tools × 8 variants |

## Problems and decisions

### 1. Upstream moved the palettes (v5)

**Problem.** The plan was to read each variant's palette from its `modus-<variant>-theme.el`
file. In upstream v5 those files are ~92-line wrappers with no colours. All 8 palettes now
live in `modus-themes.el` as `modus-themes-<variant>-palette`. Each one also **appends a
shared list, `modus-themes-common-palette-mappings`**, of about 95 semantic mappings.

**Risk.** Copying only the per-variant lists would silently drop the shared mappings.
Nothing would error until a group asked for one of them.

**Decision: generate, don't transcribe.** Copying ~2,600 values by hand (327 entries ×
8 variants) with an LLM invites errors. The `palettes` worker was redirected
mid-task to write `tools/gen_palettes.lua`, which parses upstream and writes all 8 files.
It merges variant entries over common ones, the way upstream's `append` + `assoc` does.

**Verification:**
- The worker cross-checked the generator against a separate Python parser of its own.
- The orchestrator wrote a third, separate parser and compared against upstream:
  **327/327 entries match for all 8 variants**, with nothing missing, extra or different.
- Side effect: a new Modus release means running the generator again.
- Upstream sources live in `.upstream/` (gitignored). Everyone read those instead of
  downloading their own copies.

### 2. Permission prompts made the workers stall

**Problem.** opencode asked for approval on every shell command. All three workers kept
stopping on `curl`, `find` and `git log` prompts, and approving each one by hand wasn't
workable.

**Decision.** `opencode.json` now allows all tools, with hard denies for `git push`,
`sudo`, `rm -rf /…` and `rm -rf ~…`. A running opencode session doesn't reload its config,
so each worker was stopped and restarted with `--auto -s <session-id>` in the same pane.
Their history carried over; only the tool call in flight was lost, and they were told to
resume.

> ⚠️ `opencode.json` pins a private model gateway and auto-approves commands. Remove it
> (or gitignore it) before publishing the repo.

### 3. herdr status flicker

**Problem.** herdr sometimes reported a working agent as `blocked`, and
`agent prompt` then refused to send.

**Decision.** The orchestrator's monitor script stopped trusting the status field. It
checks the screen for an actual permission dialog ("Permission required" / "Allow once")
and treats the status only as "finished or not". Prompts that were refused got a retry.

### 4. Git rewrites HTTPS to SSH

**Problem.** The global git config rewrites `https://github.com/` to SSH, and no SSH key
was loaded, so every clone failed. This blocked the `plugins` worker's source audit and a
clone of the user's `.nix` repo.

**Decision.** The worker downloaded tarballs from `codeload.github.com` instead.
The `.nix` clone was dropped: the user chose to take a tarball of the project instead.

### 5. A worker pane was closed mid-session

The `palettes` pane disappeared (closed from the UI). The worker was restarted in a new
pane (`w5:p6`) on the same opencode session, with history intact. Pane `w5:p5` turned out to be
the user's own Neovim window and was left alone.

### 6. Is ours better than miikanissi/modus-themes.nvim?

The existing port was cloned and compared:

- **It's more mature:** 454 stars, ~3 years old, 26 exports for other apps.
- **Its base colours are accurate:** 96 of the 98 shared base colours match upstream.
  `bg_active` and `bg_inactive` differ.
- **It has no semantic mappings.** It keeps the raw colours and chooses colours per
  highlight by hand. Ours keeps upstream's ~200 mappings per variant, so the
  tinted, deuteranopia and tritanopia variants carry through exactly as Modus designs them.
- **Its plugin coverage is thinner:** no blink.cmp, nvim-dap or diffview groups.

**Decision (user):** keep and improve this port. The improvement round
targeted what the other port does better (extras, a lualine theme, real-world accuracy)
and what only ours can claim (fidelity that can be checked).

### 7. The first build was untested in practice, so it got audited

The first pass passed the smoke test, but "loads without error" isn't "correct".
Three audits followed.

**a) Faithfulness to upstream faces (`editor`).** Every core group with an Emacs
equivalent was compared against its face definition in `modus-themes.el`. Examples:

- `StatusLine` was bold; upstream `mode-line` is not. It also gained an underline in the
  border colour, Modus' own terminal fallback for its box border (Neovim has no boxes).
- Many groups were bold all the time where upstream is bold only with
  `modus-themes-bold-constructs`. These now follow `opts.bold_constructs` and
  `opts.italic_constructs` exactly as upstream does.
- Headings stay bold all the time: upstream's default heading setting resolves to bold.
- `@lsp.*` semantic tokens link to treesitter captures. Upstream has no
  semantic-token faces to copy.

**b) Plugin group names (`plugins`).** Every highlight group in the 22 plugin modules
was checked against the plugin's current source, counting names the plugins build
dynamically (`"Snacks" .. key`, `GitSigns<Type><Kind>`, `CmpItemKind<Kind>`, …).

- **108 invented or outdated names were removed and 146 real ones added.**
- Worst case was snacks.nvim: 57 removed, 65 added. Also oil (−14/+13), fzf-lua (+16)
  and neogit (−5/+10).
- The first pass had produced plausible-looking names that don't exist.
- The orchestrator then re-checked blink (45), gitsigns (36) and flash (9) separately:
  0 missing.

**c) Contrast (`tests/contrast.lua`, orchestrator).** WCAG contrast is checked for every
text group we define, in every variant.

- *First attempt:* a flat 7:1 bar produced hundreds of failures. Investigation showed
  **upstream itself doesn't hold 7:1 for secondary text**: `fg_dim` on the tinted
  background is 6.6:1, and dim text on dim backgrounds is about 5.5–6.3:1. A flat 7:1 bar
  would flag Modus' own design.
- *Second step:* noise was excluded: Neovim's built-in `Nvim*` groups, cursors,
  deliberately hidden text (fg == bg), and decoration in upstream's `border` colour.
- *Decision:* the test enforces **WCAG AA (4.5:1) as the minimum**. At 4.5 it found
  **13 real failures**, for example `NvimTreeWindowPicker` with black on dark magenta
  at 2.4:1, and `PmenuExtraSel` and `MatchParen`. All are fixed:
  **0 failures in all 8 variants**.

### 8. Where we deliberately depart from upstream (open to reversal)

The orchestrator first assumed upstream never puts text under 4.5:1. **That was wrong.**
The `plugins` worker found, and the orchestrator confirmed, that upstream's rainbow colours
drop as low as 3.68:1 in operandi-tinted. Enforcing 4.5:1 therefore means a few
deliberate departures from upstream:

| Group | Upstream | Ours | Why |
|---|---|---|---|
| `RainbowDelimiter*` | `rainbow_0..8` | same hue from safer semantic colours where a rainbow colour is < 4.5 | operandi rainbow_1/2/4 = 3.9–4.2; tinted down to 3.68 |
| `MatchParen` (vivendi-tinted only) | `bg_paren_match` | `bg_paren_expression` | upstream pair is 4.31:1; no palette foreground reaches 4.5 on it |
| Hidden/inactive tabs (`MiniTabline*`, `NeoTreeTabInactive`) | `bg_tab_other` | `bg_dim` | dim text on `bg_tab_other` < 4.5 in light variants |
| `PmenuExtraSel` | (no upstream face) | `fg_main` on `bg_completion` | readable text on the selected item |

To prefer exact upstream over AA: revert those groups and run the test with a lower floor
(`nvim --headless -u NONE -l tests/contrast.lua 4`).

## What was added in the improvement round

- `:Modus <variant>`, `:Modus toggle` and `:Modus` (show current), with tab completion.
- `lua/lualine/themes/modus.lua`: mode colours from upstream's intense backgrounds, body
  from upstream's mode-line colours.
- `tools/gen_extras.lua` → `extras/`: kitty, ghostty, alacritty, wezterm, foot, tmux, fzf
  for all 8 variants (56 files).
  - Terminal ANSI colours match Neovim's `terminal_color_*` exactly.
  - All TOML and shell files parse.
- `tests/contrast.lua`: WCAG audit, usable as a CI check.

## Verification status (final)

| Check | Result |
|---|---|
| `tests/smoke.lua`: all 8 variants load | ✅ 1438 groups each, no errors |
| Palettes vs upstream (separate parser) | ✅ 327/327 × 8, 0 diffs |
| `tests/contrast.lua 4.5` | ✅ 0 failures × 8 |
| Broken highlight links | ✅ 0 |
| Hardcoded hex in group modules | ✅ none, everything goes through the palette |
| Plugin names vs plugin source | ✅ full audit by worker; spot-check of 90 names by orchestrator, 0 missing |
| Extras: ANSI matches Neovim, files parse | ✅ |
| Viewed in a real editing session | ❌ **not yet**: every check so far is automated |

## Lessons

1. **Check upstream's current layout before planning around it.** A v5 refactor made the
   original plan wrong within minutes.
2. **Generate data, don't transcribe it.** A parser is checkable and reusable; hand copies
   drift.
3. **Strict lookups beat silent nils.** The erroring palette caught typos all session.
4. **"It loads" isn't "it's right".** The first pass passed every smoke test while carrying
   108 invented plugin names, a bold status line, and 13 text groups under AA contrast.
5. **Check claims, including your own.** The orchestrator's "upstream never goes below 4.5"
   was wrong. It was caught because a worker reported its evidence, and the orchestrator
   re-ran the measurement instead of trusting either side.
6. **Look for prior art before building.** The existing port should have been checked at the
   start. It didn't change the outcome here, but it would have shaped the plan sooner.

## Costs

The workers' panes showed about $0.05–0.25 per session. Counters reset when workers
restarted, so there's no exact total. The order of magnitude for the whole build is well
under $1 of DeepSeek usage.
