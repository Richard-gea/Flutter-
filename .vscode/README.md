This folder contains workspace settings to ensure the VS Code integrated terminal uses PowerShell on Windows.

How to test

1. In VS Code open the Command Palette (Ctrl+Shift+P) and run "Terminal: Create New Integrated Terminal".
2. The new terminal should launch using PowerShell.
3. Run a quick Flutter check to confirm environment is OK:

```powershell
flutter --version
flutter doctor -v
```

If your PowerShell is installed in a different location, update the path in `.vscode/settings.json` to the correct executable.

To change the default terminal manually: open Settings (Ctrl+,) -> Terminal -> Default Profile -> choose your preferred shell.
