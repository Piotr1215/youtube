---
theme:
  override:
    code:
      padding:
        horizontal: 2
        vertical: 1
      background: true
---

# Beyond Copy and Paste

> Bring the value to the cursor instead of going to find it

<!-- new_lines: 2 -->

```bash +exec_replace
figlet -f small -w 84 "Beyond"
figlet -f small -w 84 "Copy and Paste"
```

<!-- end_slide -->

## Manual Copy and Paste

> How does a value get from where it lives to where the cursor is?

```bash +exec_replace
./journey.sh 1
```

<!-- end_slide -->

## Copying with the Mouse

> Select it, copy it, paste it: where everyone starts.

```bash +exec_replace
./ladder.sh 1
```

```bash +exec_replace
printf '  \e[32m%s\e[0m\n' '✓ Works in every app.'
printf '  \e[31m%s\e[0m\n' '✗ Each copy replaces the last.'
```

<!-- end_slide -->

## Clipboard History

> A clipboard manager keeps every copy, and there are plenty to choose from.

```bash +exec_replace
./ladder.sh 2
```

```bash +exec_replace
printf '  %s\n' 'copy ─▶ clipboard ─▶ paste'
printf '  %s\n' '            │'
printf '  %s\e[36m%s\e[0m%s\n' '            └─▶ ' 'history' ', newest first ─▶ pick an older copy ─▶ paste'
echo
printf '  \e[32m%s\e[0m\n' '✓ Any earlier copy comes back.'
printf '  \e[31m%s\e[0m\n' '✗ The hand still leaves the keyboard to make each copy.'
```

<!-- end_slide -->

## Terminal Tools

> What if the hand never leaves the keyboard?

```bash +exec_replace
./journey.sh 2
```

<!-- end_slide -->

## Copying What a Command Prints

> A global alias works anywhere on the line: C at the end copies the output.

```bash +exec_replace
./ladder.sh 3
```

```bash +exec_replace
printf '  \e[90m%s\e[0m\n' "alias -g C='| tee >(sed … | perl … | xsel --clipboard)'"
printf '\n'
printf '  \e[36m%s\e[0m%s\n' 'realpath … C' ' ─▶ realpath … | tee ─┬─▶ screen'
printf '  %s\n' '                                  └─▶ drop colours, last newline ─▶ clipboard'
echo
printf '  \e[32m%s\e[0m\n' '✓ Copies from the keyboard.'
printf '  \e[31m%s\e[0m\n' '✗ The value has to be printed first.'
```

<!-- end_slide -->

## A Path at the Cursor

> zsh completes a path inside the command, with nothing to install.

```bash +exec_replace
./ladder.sh 4
```

```bash +exec_replace
printf '  \e[90m%s\e[0m\n' 'the first letters of each part'
printf '  \e[36m%s\e[1;33m%s\e[0m\n' 'rg -w Paste .c/al/al' '                     Tab'
printf '  \e[36m%s\e[32m%s\e[0m\n\n' 'rg -w Paste ' '.config/alacritty/alacritty.toml'
printf '  \e[90m%s\e[0m\n' 'a pattern, at any depth'
printf '  \e[36m%s\e[1;33m%s\e[0m\n' 'rg -w Paste .config/**/alac*.toml' '        Tab'
printf '  \e[36m%s\e[32m%s\e[0m\n' 'rg -w Paste ' '.config/alacritty/alacritty.toml'
echo
printf '  \e[32m%s\e[0m\n' '✓ The path lands in the command, with no copy and no paste.'
printf '  \e[31m%s\e[0m\n' '✗ Paths only, and only at the prompt.'
```

<!-- end_slide -->

## Beyond the Terminal

> What would bring any value to the cursor, in any window?

```bash +exec_replace
./journey.sh 3
```

<!-- end_slide -->

## What the Fix Needs

> Each limit met so far names a job, and each job gets a piece.

```bash +exec_replace
printf '  \e[90m%s\e[0m\n\n' 'limit so far                    the fix needs             piece'
printf '  \e[31m%s\e[32m%s\e[1;36m%s\e[0m\n' '✗ completion only at a prompt   ' '✓ keys heard in any app   ' 'AutoKey'
printf '  \e[31m%s\e[32m%s\e[1;36m%s\e[0m\n' '✗ paths and nothing else        ' '✓ lists of anything       ' 'a file or a program'
printf '  \e[31m%s\e[32m%s\e[1;36m%s\e[0m\n' '✗ choices stay in the shell     ' '✓ a menu over any window  ' 'rofi'
printf '  \e[31m%s\e[32m%s\e[1;36m%s\e[0m\n' '✗ a copy still needs a paste    ' '✓ the pick at the cursor  ' 'a clipboard paste'
echo
printf '  \e[33m%s\e[0m\n' 'A bash script, the value picker, ties the pieces together.'
```

<!-- end_slide -->

## From Keys to Value

```bash +exec_replace
just plantuml use-shortcut
```

<!-- end_slide -->

## Kinds of Shortcut

> The kind decides where the value comes from.

```bash +exec_replace
files='~/dev/youtube/semicolon-shortcuts/files'
kind() { printf '  \e[1;36m%s\e[0m\n' "$1"; }
flow() { printf '    \e[1;33m%-8s\e[0m%s\n' "$1" "$2"; }
path() { printf '            \e[90m%s\e[0m\n' "$1"; }
kind 'Pick from a list'
flow ';;dot' '─▶ menu of dotfiles ─▶ /home/…/alacritty.toml'
path "${files}/dot.sh"
echo
kind 'Paste the value of a command'
flow ';;date' "─▶ no menu ─▶ $("${HOME}/.config/value-sets/date" | cut -d' ' -f1)"
path "${files}/date.sh"
echo
kind 'Build a command'
flow ';;ssh' '─▶ menu of hosts ─▶ ssh web-1 at the prompt, not run'
echo
kind 'Paste a snippet'
flow ';;it' '─▶ no list, no menu ─▶ the whole issue template'
path "${files}/issue_template.txt"
echo
printf '  \e[32m%s\e[0m\n' '✓ A list is a file, or a program that runs each time the word is typed.'
```

<!-- end_slide -->

## AutoKey Configuration

> The dotfiles picker in AutoKey: the word to hear, and the script to run.

```bash +exec_replace
p="$HOME/dev/dotfiles/.config/autokey/data/My Phrases"
files='~/dev/youtube/semicolon-shortcuts/files'
printf '\e[33m%s\e[90m%s\e[0m\n' 'the word     ' "${files}/dot_picker.json"
jq -C '{type, omitTrigger} + (.abbreviation | {abbreviations, immediate, backspace})' "$p/.dot_picker.json"
printf '\n\e[33m%s\e[90m%s\e[0m\n' 'the script   ' "${files}/dot_picker.py"
grep 'Popen' "$p/dot_picker.py" | sed -E 's/(\.sh",) /\1\n                  /' |
	bat -l python --style=plain --color=always --decorations=always
```

<!-- end_slide -->

## The Picker's Interface

> A list name in, a value at the cursor out, and the list says what to paste.

```bash +exec_replace
files='~/dev/youtube/semicolon-shortcuts/files'
printf '  \e[36m%s\e[0m%s\n\n' '~/dev/dotfiles/scripts/__value_picker.sh' ' <list> [letters to erase]'
printf '  \e[36m%s\e[0m%s\n' '~/.config/value-sets/<list>' ', such as the dotfiles list'
printf '    \e[90m%s\e[0m\n' "${files}/dot.sh"
printf '    \e[33m%s\e[0m%s\n' 'a plain file          ' 'each line is a value'
printf '    \e[33m%s\e[0m%s\n\n' 'a program             ' 'each line it prints is a value'
printf '  \e[90m%s\e[0m\n' 'a line'
printf '    \e[33m%s\e[0m%s\n' 'VALUE                 ' 'pasted as it is'
printf '    \e[33m%s\e[0m%s\n' 'VALUE | label         ' 'the menu shows it all, VALUE is pasted'
printf '    \e[33m%s\e[0m%s\n' 'VALUE<TAB>label       ' 'the menu shows the label, VALUE is pasted'
```

<!-- end_slide -->

## A File Picked Mid-Command

> The word opens a menu over the window, and the choice lands at the cursor.

```bash +exec_replace
./ladder.sh 5
```

```bash +exec_replace
printf '  \e[36m%s\e[1;33m%s\e[0m\n' 'rg -w Paste ' ';;dot␣'
printf '  %s\e[90m%s\e[0m\n' '  │ ' 'typed like any other text'
printf '  %s\n' '  ▼'
printf '  %s\e[1;36m%s\e[0m\n' 'a menu over the window ─▶ ' '> alacritty.toml'
printf '  %s\e[90m%s\e[0m\n' '  │ ' 'Enter'
printf '  %s\n' '  ▼'
printf '  \e[36m%s\e[0m\n' 'rg -w Paste /home/decoder/dev/dotfiles/.config/alacritty/alacritty.toml'
echo
printf '  \e[32m%s\e[0m\n' '✓ Mid-command, with no trip to the clipboard.'
```

```bash +exec +acquire_terminal
/// ./demo.sh shell <<'EOF'
rg -w Paste ;;dot
/// EOF
```

<!-- end_slide -->

## Building a Shortcut

```bash +exec_replace
just plantuml build-shortcut
```

<!-- end_slide -->

## Getting Started

> Any tools that fill these roles will do. The value picker is the part to adapt.

```bash +exec_replace
printf '  \e[90m%s\e[0m\n\n' 'role                        shown here          on Wayland'
printf '  \e[33m%s\e[36m%s\e[0m%s\n' 'hears the typed word        ' 'AutoKey             ' 'espanso'
printf '  \e[33m%s\e[36m%s\e[0m%s\n' 'shows a menu                ' 'rofi                ' 'rofi 2.0, fuzzel'
printf '  \e[33m%s\e[36m%s\e[0m%s\n' 'pastes at the cursor        ' 'xclip, xdotool      ' 'wl-copy, ydotool'
echo
printf '  \e[90m%s\e[0m\n' 'the value picker, in the dotfiles repo'
printf '  \e[36m%s\e[0m\n' '~/dev/dotfiles/scripts/__value_picker.sh'
echo
printf '  \e[1;33m%s\e[0m\n' '▶ First list: a value per line in ~/.config/value-sets/'
```

<!-- end_slide -->

## Takeaways

```bash +exec_replace
printf '  \e[32m%s\e[0m\e[36m%s\e[0m%s\n' '✓ ' 'so what     ' 'the value comes to the cursor, in any app'
printf '  \e[32m%s\e[0m\e[36m%s\e[0m%s\n' '✓ ' 'now what    ' 'a list of values and a word that opens it'
printf '  \e[1;33m%s\e[0m\e[36m%s\e[0m%s\n' '▶ ' 'then what   ' 'a first list for the value that keeps sending you away'
```

<!-- end_slide -->

## Resources

```markdown +no_background
Dotfiles:    https://github.com/Piotr1215/dotfiles
AutoKey:     https://github.com/autokey/autokey
espanso:     https://espanso.org
rofi:        https://github.com/davatorium/rofi
Channel:     youtube.com/@cloud-native-corner
```

<!-- end_slide -->

# That's All Folks! 👋

```bash +exec_replace
echo "That's all folks!" | figlet -f small -w 84
```
