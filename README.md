# SmashFile Homebrew tap

The SmashFile PDF toolkit for macOS and Linux: `smf`, the PDF command line, and `smashfile-mcp`,
a local MCP server that lets AI assistants read and edit PDF files on your computer.

```sh
brew install smashfile/tap/smashfile
smf --help
```

Connect the MCP server to Claude Code:

```sh
claude mcp add smashfile -- smashfile-mcp --root ~/Documents
```

Documentation: https://toolkit.smashfile.com/ · Licence: Apache-2.0

The formula is generated from the toolkit repository (`packaging/homebrew/render-npm.mjs`); don't
edit it by hand.
