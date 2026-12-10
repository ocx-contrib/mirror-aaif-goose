---
title: goose
description: An open-source, extensible AI agent that runs from the command line, works with any LLM and connects to tools via MCP
keywords: goose,ai,agent,llm,mcp,cli,coding-agent,recipes,aaif
---

# goose

goose is an open-source, extensible AI agent. It runs on your machine, works
with the LLM provider of your choice (hosted or local), and uses the Model
Context Protocol (MCP) to connect to tools and data sources. Drive it
interactively in a terminal session, run it headless from scripts and CI, or
package repeatable workflows as shareable recipes.

## What's included

- **goose** — the command-line agent: interactive `session`, headless `run`,
  `recipe` utilities, `mcp` servers bundled with goose, `serve` / `acp` agent
  servers, scheduled jobs, and shell completion generation.

## What's not included

- The goose desktop application (the `Goose-*` archives, installers, `.deb`,
  `.rpm` and Flatpak packages).
- The Vulkan and CUDA local-inference builds of the CLI.
- The separate `goose-acp` binary.

## Notes

- goose needs credentials for an LLM provider (or a local model) before an
  agent session can do anything; run `goose configure` once.
- On Linux the glibc build is used on glibc hosts and a fully static build on
  musl hosts (for example Alpine). macOS (Intel and Apple Silicon) and Windows
  (x86_64) are covered; upstream publishes no Windows arm64 CLI.

## Links

- [goose Documentation](https://goose-docs.ai/)
- [goose on GitHub](https://github.com/aaif-goose/goose)

## License

goose is licensed under **Apache-2.0**. See `NOTICE.md` in the mirror
repository for attribution details.
