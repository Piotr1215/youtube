# AGENTS.md

Guidance for coding agents working in this repository.

These rules govern this public repo only. Every deck made here lives here, and no other repo's rules, partials or decks belong in this file.

## Mission

From the channel's description: "My mission is to share enthusiasm and appreciation for digital technology. I want to inspire you to try tools, create and use software and learn new things." Every deck is measured against it:

- The viewer leaves wanting to try something. The end names a first step that works on their own machine, and ideas for their own work beyond the talk's example.
- Enthusiasm comes from understanding. Show how the thing works inside, with a diagram, before showing what it does; one good example is enough.
- Appreciation has people in it. Say who built a tool, when, and which problem they had, with a source.
- Say why it is worth it, and where the obvious alternative is better. A talk without a downside sounds like an advert.
- Viewers are free to build their own. Leave something open for them, and never end on the presenter's tool alone.

## Build & Test Commands
- Run slide presentations: `just present` or `slides slides.md`
- Run a demo script: `bash demo.sh` or `./demo.sh`
- Run a single Lua test: `busted path/to/test/file_spec.lua`
- Create diagram: `just plantuml diagram_name` or `just digraph diagram_name`
- Generate ASCII art: `just intro "Your Title"` or `just intro_toilet "Your Title"`

## Code Style Guidelines
- Bash scripts: Use `set -euo pipefail` for strict mode
- Use proper error handling with informative messages and exit codes
- Quote all variables to prevent word splitting: `"${var}"`
- Lua: Module pattern with local M = {} and return M
- Indentation: Use tabs for bash scripts, 2 spaces for Lua
- Naming: Use snake_case for variables and functions
- Comments: Add clear, concise comments for complex logic
- Shell functions: Document params at function beginning
- Prefer absolute paths in shell scripts where possible
- Validate user inputs before processing

## Slides.md Format
- Use `<!-- end_slide -->` to separate slides
- Heading levels for slide structure (h1, h2, etc.)
- Code blocks with language specified (```bash)
- Use `` ```bash +exec_replace`` for running commands that replace their output in slides
- Use `` ```bash +exec`` for running commands that show output inline
- For emphasized text, use `*text*` and align asterisks in lists:
  ```
  - First point:           *emphasized text*
  - Second longer point:   *another emphasis*
  - Third point:           *more emphasis*
  ```
- Emoji usage for visual appeal (🚀, 💡, 📚)
- Start with intro slide and end with "That's All Folks!" slide
- Use blockquotes (>) for important definitions
- Include resources section with links
- Run demos in presenterm's own terminal with `+exec +acquire_terminal` (see Replayable Demos). `tmux switchc -t session-name` is only for a free-flowing demo in another app.

## Diagram Format & Tools
- PlantUML (.puml files): Use `@startuml/@enduml` tags for sequence diagrams
  - Run with `just plantuml diagram_name` from the directory containing the diagram
  - Supports participants, actors, arrows, loops, groups for sequence diagrams
  - Example: `` ```bash +exec_replace`` with `just plantuml diagram_name` in slides to render ASCII art diagrams
- Graphviz (.dot files): Use `digraph G {}` for directed graphs 
  - Run with `just digraph diagram_name` to render as ASCII art
  - Supports nodes, edges, subgraphs, clusters, and styling
  - Rendered with graph-easy for ASCII output in terminal
  - SVG versions stored in diagrams/rendered/ directory
- Each diagram should be in its own file in the diagrams/ subdirectory
- Follow diagram naming pattern matching slide content focus
- Keep diagrams simple with clear visual hierarchy and readable labels

  Recording Options:
  - Live demo: demo.sh run from the slide with `+acquire_terminal`; a tmux session only for free-flowing demos
  - VHS recording: tapes in vhs/ render polished GIFs/videos with `vhs <tape>.tape` (the justfile has no `record` recipe)
  - See vhs/ directory for templates (kubectl-demo, nvim-demo, demo-template)
  - Tip: VHS recordings are great for consistent, repeatable demos and thumbnails

  Formatting Best Practices:
  - Use `> Quote` for SINGLE LINE emphasis only
  - Multi-line content → use code blocks (```markdown)
  - Use colored printf rows (✓ green, ✗ red, labels cyan) for sequences, steps, or comparisons; markdown tables render plain
  - figlet: Use `-w 90` for width, `-f small` or other fonts as needed
  - Images: Add with ![alt](./path.png) for visual appeal
  - End every slide except the last with `<!-- end_slide -->`

  Colored Text (BEST → WORST):

  1. **BEST - printf with ANSI escape codes** (full color control):
     ```bash +exec_replace
     printf '\e[1;36m%s\e[0m\n' "Title in cyan bold"
     printf '\e[33m%s\e[0m\n'   "Section header in yellow"
     printf '  \e[32m%s\e[0m  %s\n' "Label " "description"
     printf '  \e[35m•\e[0m %s\n' "Bullet point"
     ```
     Color codes: 31=red, 32=green, 33=yellow, 34=blue, 35=magenta, 36=cyan, 37=white
     Bold: `\e[1;NNm`, Reset: `\e[0m`
     For aligned columns, pad with trailing spaces inside the string (not %-Ns)
     to avoid multi-byte UTF-8 characters breaking alignment.

  2. **GOOD - Markdown code block** (simple, no color):
     ```markdown
     Plain centered text
     ```

  3. **AVOID - ccze pipe** (unreliable color, no control over what gets highlighted):
     ```bash +exec_replace
     cat << 'EOF' | ccze -A
     ccze only colorizes log-like patterns
     EOF
     ```

  4. **AVOID - Blockquotes for multi-line** (inconsistent):
     > Use blockquotes only for single-line emphasis

  Rules:
  - NEVER use `<!-- pause -->` in slides
  - AVOID sandwich pattern: blockquote → code block → blockquote
  - Blockquotes (>) are for single-line emphasis ONLY

Avoid sandwitching content between two blockquotes. ONly one blockqute per page.

## Deck Structure

`slides_template.md` holds this structure; `just start <folder>` copies it with `journey.sh`. `tmux-regex-copy/` is the reference deck.

- Write `narrative.md` first and have Codex Astra review it (`~/.claude/scripts/__narrative_review.sh <deck>`), then build the slides without waiting for an approval: the presenterm-writer skill's Step 0 and quality gate apply to every deck here, and nothing below overrides them. The story decides how many slides each beat needs.
- Tell a story in chapters, from the viewer's problem to their next action: why it matters, basic concepts, built-in or existing ways, the solution, how it works, getting started. Rename and merge to fit the topic.
- Open every chapter with a divider slide: a noun phrase `##` heading, one blockquote question the chapter answers, and `./journey.sh N`. The map shows viewers where they are and cues the presenter to introduce the chapter.
- The chapters are strung on one thread. Edit `chapters` in the deck's `journey.sh` to match the divider headings, in order, and `links` to say what leads from each to the next: what the chapter gave and what it left open. `narrative.md` has the same lines, and the narration speaks them at each change of chapter. A chapter that could swap places with its neighbour is in the wrong story.
- Show the payoff early, once the viewer knows the problem it solves: inside chapter one, before any concept, never before the problem.
- So what, now what, then what shape the whole deck. Answer them once on a Takeaways slide near the end (each question with its meaning in grey and the answer below it, as in `slides_template.md`), not on every slide.
- A chapter holds only its own slides. After inserting or moving a divider, check that the slides following it belong to it.
- A title says what the slide shows, in the words the presenter would use to introduce it: "Useful Tools in Moreutils", "Using an LLM as a Classifier", "How LoRA Fine-tuning Works". Never a dramatic phrase that needs the talk to make sense ("The Whole Sentence at Once"), and never bare terms like a man page heading ("Standard Streams and Exit Codes", better "How Unix Commands Work Together"), and never a title that only says that something happens ("What Happens When a Pipe Runs", better "How the Shell Connects Commands with Pipes"). Every line on a slide and the links of the map are as plain.

## Slide Content

- A slide is a PowerPoint page that can run commands: a cue for the presenter and an anchor for the audience, who must see at first glance what it shows. A colored diagram of how the thing works does this best.
- The presenter talks over every slide. A slide carries one visual and at most one or two short lines; the explanation is spoken.
- Prefer ASCII diagrams and colored printf rows to prose. Mermaid and images do not render in Alacritty.
- Keep rendered lines within 84 columns; the slide terminal is about 100 columns at recording font size.
- Nerd Font glyphs render zero width in presenterm and shift everything after them. Use plain Unicode: `›` `•` `▶` `✓` `✗` `│` `─`.
- Draw boxes open on the right, with no right border, so uneven line lengths never break the frame.
- Put a colored summary line below a diagram, separated by a blank line.
- Do not count what need not be counted. "Six reports of the outage use four different wordings" would say the same with twenty and seventeen, so say what differs and why: "The same outage is reported in different words, and uniq compares characters." A number stays only when it is the point: a year, a cutoff, a measured result. Number slogans ("Two queries, two pastes") go too.
- Foundations come first and get as many slides as they have steps, each with one small aha moment. The audience uses the tools daily and knows them in fragments, so lay out every building block, show the real thing with real values, and let each slide answer the question the one before leaves open. Explain every term and acronym where it first appears: what kind of thing it is, what the letters stand for, one example.
- A chart names both axes and marks the points the story uses. A picture of measured values shows all of them.
- Every slide shows something: a colored drawing of how a thing works, a real file or a live command, in a good mix. That is the strength of a terminal presentation.
- A slide that explains nothing new goes, or its idea moves into the slide before. The presenter would skip it.
- Box diagrams have exactly aligned walls. Draw them on a grid with code, never by counting spaces.
- Verify every technical claim against the source or by running it, and show real output. Check what a feature can and cannot do before contrasting it with the tool.

## Replayable Demos

`semicolon-shortcuts/demo.sh` is the reference.

- A demo runs inside presenterm's terminal, on the slide of the milestone it proves: `+exec +acquire_terminal +no_background` with its setup on hidden `/// ` lines. `./demo.sh shell <<'EOF'` starts the presenter's own zsh with the slide's commands queued by `print -z`, so each runs with Enter, and Ctrl+D returns to the slide. Opening a window for every demo makes the presenter leave the deck, and Piotr rejected it (28 Nov 2026).
- A tmux session with caption cards (`tmux-regex-copy/demo.sh`) is only for a free-flowing demo across other apps. Captions then go in a floating pane (`tmux new-pane -x -y -X -Y -T`), never the status bar, which viewers barely see.
- `tmux send-keys` cannot type into a `display-popup`: the popup drops keys flagged as sent. Run the popup's command in a floating pane and send keys to that pane id.
- Switch the client back to the slides when the demo ends or fails (`trap finish EXIT`).

## Testing and Commits

- Ask before running a test that touches tmux. Use a sandbox socket (`tmux -S "$(mktemp -d)/sock"`), never the default server, and never run `tmux kill-server` without `-S`.
- Check slides headlessly: run `presenterm --validate-overflows -X -x presentation.md` in a sandboxed tmux session and `capture-pane -p` each slide.
- Commit deck files by explicit path (`git commit -- deck/presentation.md`), never `git commit -a`: other decks carry unrelated work in progress.
