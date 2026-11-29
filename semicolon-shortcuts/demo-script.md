# Demo Script

What to do, what appears and what to say, for rehearsal and recording. The wording is a starting point. The story around each demo is in `narrative.md`.

## Before a take

- Run `just reset` in the deck folder. It moves the last take's picker to `.takes/`.
- Run `exec zsh` in any shell opened before 29 November, and start the deck again.
- Keep the AutoKey window off screen until demo 2. It lists the name of every entry, and a click on a phrase shows its text.
- Type only the words in this script. Some others open private menus.

## Demo 1: A file picked mid-command

Slide: A File Picked Mid-Command.

### 1. The command waits

- Do: Ctrl+E.
- Screen: the prompt, with `rg -w Paste ` already typed.
- Say: "I am in the middle of a command. I want to know how paste is bound in my terminal, and the one thing missing is the file."

### 2. The word

- Do: type `;;dot` and Space.
- Screen: a menu of dotfiles over the window.
- Say: "I type a word, like any other text, and a space. The menu opens over whatever I am in."

### 3. The pick

- Do: type `alac`, then Enter on `alacritty.toml`.
- Screen: the full path, where the word was.
- Say: "I pick the file, and the path is at the cursor. I never left the command, and it has not run."

### 4. The answer

- Do: Enter.
- Screen: `{ key = "Insert", action = "Paste", mods = "Shift" },`
- Say: "There it is. Shift and Insert."
- Do: Ctrl+D, back to the slide.

Recovery: Esc closes the menu and leaves the word typed. Ctrl+U clears the line. Ctrl+D and Ctrl+E start again.

## Demo 2: Building a shortcut

Slide: Building a Shortcut, then a second terminal pane and the AutoKey window.

### 1. The need

- Do: show the diagram.
- Say: "Let me build one from nothing. I keep looking up the same project pages, so the word will be docs, and the list will hold their addresses."

### 2. The list

- Do: in the pane, open `nvim ~/.config/value-sets/docs`. Type `https://github.com/junegunn/fzf | fzf` and save.
- Screen: a file with a single line.
- Say: "First the list. The value goes before the bar, and after it a label I will recognize."

### 3. The script

- Do: in the AutoKey window, select My Phrases, then New, Script. Name it `docs_picker`, and paste the line below.
- Screen: the script in the AutoKey window.
- Say: "Then the script. It starts the picker and names the list. Nothing in it is about docs except that name."

```python
import subprocess; subprocess.Popen(["/home/decoder/dev/dotfiles/scripts/__value_picker.sh", "docs"])
```

### 4. The word

- Do: in the same window, Abbreviation, Set. Add `;;docs`, tick Omit trigger character, leave the rest, and save.
- Screen: the abbreviation next to the script.
- Say: "And the word it listens for. I save, and there is nothing to restart."

### 5. The first use

- Do: at the prompt, type `curl -sI ;;docs` and Space.
- Screen: `curl -sI https://github.com/junegunn/fzf`
- Say: "A list with a single line has nothing to ask, so it pastes right away."

### 6. The list grows

- Do: back in the list, add `https://github.com/davatorium/rofi | rofi` and save. At the prompt, Ctrl+U, then `curl -sI ;;docs` and Space. Pick rofi.
- Screen: a menu, then `curl -sI https://github.com/davatorium/rofi`
- Say: "I add a line, and the same word opens a menu. AutoKey was not touched. From here on, a new value is a new line in a file."

Recovery: if the word stays as typed, click into the terminal and type it again after a space. If AutoKey did not save, press Ctrl+S in its window. For a new take, `just reset`.

## Demo 3: Text in, text out

Slide: none yet. It goes after Text In, Text Out, once that part of the narrative is approved. Until then, start it with Ctrl+E on A File Picked Mid-Command and clear the line with Ctrl+U.

### 1. The text

- Do: type `show the last 3 commits that touched `
- Screen: a sentence at the prompt, not a command.
- Say: "This is a sentence, and I do not remember the command for it."

### 2. The chain

- Do: type `;;dot;;claude` and Space.
- Screen: the menu of dotfiles.
- Say: "Two words with no space between them. The first adds to my text. The second gets everything I have written so far."

### 3. The pick

- Do: type `alac`, then Enter.
- Screen: the path joins the sentence, and a box opens over the terminal. Under the line it shows the sentence the model will get.
- Say: "The path lands in the sentence. The second word asks if I want to add anything, and most of the time I just close the box."

### 4. The request

- Do: type `give me the command`, then Esc and `ZZ`.
- Screen: the box becomes a tall strip in the corner that names the model and scrolls what it does. After about ten seconds, a `git log` command in place of the sentence, not run. The wording differs a little between takes. The strip shows tool calls and paths, so read it before the take goes out.
- Say: "I could have typed the request in the sentence too, the model knows which part is which. What comes back is a command, and it waits for me to press Enter."

### 5. The answer

- Do: Enter, `q` if the log opens in a pager, then Ctrl+D.
- Screen: the last three commits of that file.
- Say: "Text went in, text came out. That is the whole contract, and it is why the words can follow each other."

Recovery: `:cq` in the editor, or Esc in the menu, stops the chain and leaves the text as it was at that point. This demo needs the network, so keep a good take.
