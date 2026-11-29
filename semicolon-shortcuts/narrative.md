# Narrative

## Journey

- Problem: the value I need is somewhere else, and I keep leaving what I am writing to fetch it.
- Why the usual ways fall short: copying needs the value on screen, and the terminal's own tools stop at the prompt.
- New understanding: a word typed anywhere can start a script, and the script can bring a value to the cursor.
- How each discovery leads to the next: copying leaves one clipboard, a history still needs the mouse, the terminal removes the mouse, and the terminal ends at its own window.
- What the viewer can do at the end: make a shortcut for a value they keep fetching, with the tools their own desktop offers.
- So what, now what, then what: the value comes to the cursor; a list and a word that opens it; a first list for the value that keeps sending you away.

## Subject and example

The subject is bringing a value to the cursor instead of going to find it. The example is one configuration file, found by hand, then by the shell, then by a word typed in the middle of a command. The example is spoken, and no slide depends on a demo to make its point. The only demo is the system itself: using it, then building a shortcut from nothing.

## Narration

### Manual copy and paste

1. We all start by selecting something with the mouse and copying it. It works everywhere, and the next copy wipes out the last.
2. So we install a clipboard manager. There are plenty, they all keep a history of what was copied, and the hand still goes to the mouse for every copy.

### Terminal tools

3. In the terminal a command can do the copying. A global alias expands anywhere on the line, so a capital C at the end puts the output on the clipboard. I use it all the time. It still needs a value that is already printed.
4. The shell can also find the value. It completes a path from a few letters of each part, or from a pattern, with nothing to install. That puts the path straight into the command, but only a path, and only at the prompt.

### Beyond the terminal

5. Each limit so far names a job: hear keys in any app, hold a list of anything, show a menu over any window, and put the choice at the cursor. A small script ties the pieces together.
6. The shortcut starts from what I type. A program recognizes the word and runs the script, the script shows the list, and the choice goes back to where I was typing.
7. Shortcuts come in kinds. Some let me pick from a list, some paste a command's value straight away, some build a command for me, and some just paste a snippet.
8. What makes it work is small. The app that hears the word holds its settings and a script to run, and the script takes the name of a list.
9. Here it is in use, in the middle of a command. Then I build a fresh one, live.
10. Nothing here depends on my desktop. Each role can be filled by another tool, and the picker script is the part to adapt.

## Moments

| Slide | Viewer's question | What it makes concrete |
|---|---|---|
| Copying with the Mouse | Where does everyone start? | The first rung and its limit |
| Clipboard History | Can an earlier copy come back? | A history next to the clipboard |
| Copying What a Command Prints | Can I copy without the mouse? | The global alias and where the output goes |
| A Path at the Cursor | What if it is not printed yet? | What is typed, and what Tab leaves |
| What the Fix Needs | What would work everywhere? | Each limit, the job it names, the piece that does it |
| From Keys to Value | How do the pieces work together? | The sequence, starting in any app |
| Kinds of Shortcut | What can a shortcut do? | The kinds, each with its word and what lands |
| AutoKey Configuration | Where does the word live? | The settings and the script behind the dotfiles picker |
| The Picker's Interface | What does the script expect? | What goes in and what a line of a list means |
| A File Picked Mid-Command | What does it look like in use? | The word, the menu, the finished command |
| Building a Shortcut | How is a new one made? | The sequence, before the live build |
| Getting Started | What do I need on my desktop? | The roles, with the tools that fill them |

## Live build

The fresh picker is built by hand in a separate pane, in as many takes as it needs. `just reset` clears the last take, and what it clears is moved to `.takes/`, never deleted.

Files and windows touched, in order:

1. The list, `~/.config/value-sets/docs`, holding a single line: `https://github.com/junegunn/fzf | fzf`
2. The AutoKey window. Select My Phrases, then New, Script, and name it `docs_picker`. The script is a single line:

   ```python
   import subprocess; subprocess.Popen(["/home/decoder/dev/dotfiles/scripts/__value_picker.sh", "docs"])
   ```

3. In the same window, Abbreviation, Set: add `;;docs`, tick Omit trigger character, leave the rest as it is, and save. AutoKey needs no restart.
4. At a prompt: `curl -sI ;;docs` and Space. A list with a single line pastes it at once.
5. Back in the list, add a second line: `https://github.com/davatorium/rofi | rofi`. The same word now opens a menu, and nothing in AutoKey changed.

The AutoKey window lists the names of every entry beside the new one, and clicking a phrase shows its text. Keep the first try in Alacritty. A GTK text field drops the keys AutoKey sends to erase the word. `;;?` and `;;ssh` open private menus, so neither goes on screen.

Tested on an isolated X server with AutoKey 0.95.10 and Alacritty: the same script and settings, dropped in as files, pasted the single line and the picked line every time in repeated runs. The clicks in the AutoKey window are for the rehearsal.
