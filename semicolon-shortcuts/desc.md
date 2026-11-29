A file path, today's date, the output of a command: the value is in one window and your cursor is in another. How do you bring it to the cursor without leaving the text you are writing?

This video starts with the usual ways of copying, shows where each one stops, and then shows a system that works in any Linux app you can type in. You type a short word such as ;;dot, press Space, and the value lands where the word was.

This video covers:
- Mouse and clipboard manager: work in every app, but the hand leaves the keyboard
- A zsh global alias: C at the end of a command copies what it prints
- tmux-pane-regex: take a word from the tmux pane with the keyboard
- zsh path completion: the path lands in the command, but only at the prompt
- ;;dot: pick a file from a rofi menu, in the terminal and in a graphical editor
- Four kinds of shortcut: pick from a list, paste the value of a command, build a command, paste a snippet
- ;;shell: run commands in a popup terminal, and the whole session lands in your text
- ;;shell;;haiku: pass that session to an LLM with a question, and get the answer in the same field
- How it works: AutoKey hears the word, and a Bash script of about 200 lines shows the menu and pastes the value
- What fills the same roles on Wayland

My setup is Pop!_OS on X11 with AutoKey, rofi, xclip and xdotool.

Since the recording: ;;shell;;haiku in my dotfiles now lands the answer alone. In the video the command output stays above it.

Presentation: https://github.com/Piotr1215/youtube/blob/main/semicolon-shortcuts/presentation.md
Files from the slides: https://github.com/Piotr1215/youtube/tree/main/semicolon-shortcuts/files
Value picker: https://github.com/Piotr1215/dotfiles/blob/master/scripts/__value_picker.sh
;;shell script: https://github.com/Piotr1215/dotfiles/blob/master/scripts/__shell_output.sh
Dotfiles: https://github.com/Piotr1215/dotfiles
tmux-pane-regex: https://github.com/Piotr1215/tmux-pane-regex
AutoKey: https://github.com/autokey/autokey
rofi: https://github.com/davatorium/rofi
espanso: https://espanso.org

00:00 - Introduction: Fewer Context Switches
01:06 - Copy, Paste and Clipboard Managers
02:42 - Terminal Tools
03:28 - Copying Command Output with a zsh Alias
05:11 - Picking Text in tmux
05:50 - Path Completion in zsh
06:24 - Where the Terminal Stops
09:01 - Semicolon Shortcuts: From Keys to Value
10:15 - Demo: A File Picked in the Terminal
11:18 - Demo: The Same Shortcut in an Editor
12:13 - Four Kinds of Shortcut
14:18 - Demo: Command Output with ;;shell
15:50 - Demo: Command Output to an LLM
17:34 - Rewriting a Message in Place
18:22 - How It Works: AutoKey and the Value Picker
20:47 - Adding a Shortcut
21:22 - Getting Started on X11 and Wayland
22:10 - Takeaways
24:42 - Resources and Wrap-Up
