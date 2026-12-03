# Appy for Homebrew

[Appy](https://appy.sh) is a launcher for macOS with a clipboard, snippets, a calculator, screenshots and text
capture, local voice input, an AI menu, a text editor and web apps as Mac apps, all open to your coding agent over MCP.

```sh
brew install meetmore/tap/appy
```

This installs `Appy.app` in Applications and the `appy` command line. Appy updates itself; `brew upgrade` works too.

- Add Appy to your agent: `claude mcp add appy -- appy mcp`
- Developer guide: https://appy.sh/developers/
- Remove Appy and its data: `brew uninstall --zap appy`
