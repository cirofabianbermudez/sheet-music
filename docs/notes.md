# Lilypond manual

## Installation

To install Lilypond use:
```zsh
brew install lilypond
```

To install a MIDI terminal tool use:
```zsh
brew install timidity
```

A popular IDE to use is:
```zsh
brew install --cask frescobaldi
```

## Visual Studio Code

If you want to use Visual Studio Code it is recommended to install the LaTeX
Workshop extension to have access to the PDF viewer autoreload.

Also a good idea is to create a `.vscode/tasks.json` file to create shortcuts
inside vscode and also using `cmd+shift+p` go to *Preferences: Open Keyboard Shortcuts (JSON)*
and add the special key combination:

```json
 {
   "key": "cmd+shift+m",
   "command": "workbench.action.tasks.runTask",
   "args": "Run Makefile"
}
```

