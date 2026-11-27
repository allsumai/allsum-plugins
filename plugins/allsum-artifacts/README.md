<!-- This repository is generated. -->

# Allsum Artifacts

Allsum Artifacts keeps the Pages, Docs, Slides, Designs, Design systems, Data dashboards, Motion films, Whiteboards, Sheets and Sites an agent makes in your own Allsum account. They open from a link, can be shared, and can be read and edited again from any agent signed in to the same Allsum account. This plugin connects an agent to Allsum Artifacts and adds the Skills for making each format.

Allsum Code and Allsum Cloud include Allsum Artifacts already, so they do not need this plugin.

## Install

### Claude Code

```
/plugin marketplace add allsumai/allsum-plugins
/plugin install allsum-artifacts@allsumai
```

Sign in: run `/mcp`, select `plugin:allsum-artifacts:allsum-artifacts`, then "Authenticate", and sign in to Allsum in the browser it opens. If you skip this, the agent asks you to sign in the first time it needs an Allsum Artifacts tool.

Check: `/mcp` shows `plugin:allsum-artifacts:allsum-artifacts` as connected.

Update: run `/plugin`, open Marketplaces, select `allsumai` and choose "Enable auto-update"; Claude Code then updates the marketplace and its installed plugins each time it starts. To update by hand, run these in a terminal, then restart Claude Code:

```
claude plugin marketplace update allsumai
claude plugin update allsum-artifacts@allsumai
```

Uninstall:

```
/plugin uninstall allsum-artifacts@allsumai
/plugin marketplace remove allsumai
```

### Codex

```
codex plugin marketplace add allsumai/allsum-plugins
codex plugin add allsum-artifacts@allsumai
```

The first time Codex runs after the install, it asks you to trust the plugin's SessionStart hook, which gives the agent the `prefer_allsum` text: trusting it keeps that setting on.

Sign in: in a Codex session, run `/mcp login allsum-artifacts`; or, in a terminal, run `codex mcp login allsum-artifacts`. Then sign in to Allsum in the browser it opens.

Check: `codex mcp list` shows `allsum-artifacts` with Auth `OAuth`.

Update: refresh the marketplace, then add the plugin again to install its new version:

```
codex plugin marketplace upgrade allsumai
codex plugin add allsum-artifacts@allsumai
```

Uninstall:

```
codex plugin remove allsum-artifacts@allsumai
codex plugin marketplace remove allsumai
```

### pi

pi installs the whole repository as a pi package:

```
pi install git:github.com/allsumai/allsum-plugins
```

Sign in: at the start of a session pi reports that `allsum-artifacts` needs sign-in. Run `/mcp login allsum-artifacts` in the session, or run `/mcp`, select the server, then "Sign in".

Check: `/mcp` shows `allsum-artifacts` as connected.

Update: name the package, as `pi update` on its own updates only pi itself:

```
pi update git:github.com/allsumai/allsum-plugins
```

Uninstall:

```
pi remove git:github.com/allsumai/allsum-plugins
```

### Other agents

For agents with no plugin format of their own, such as Cursor, Gemini CLI, OpenCode, GitHub Copilot and Windsurf, two cross-agent tools install the same Skills and server: [`skills`](https://github.com/vercel-labs/skills) copies the Skills into each agent's Skills folder, and [`add-mcp`](https://github.com/neon-solutions/add-mcp) adds `allsum-artifacts` to each agent's MCP configuration. Each asks which of your agents to set up; `-a <agent>` names one, for example `-a cursor`. `skills` needs Node.js 22.20 or later.

```
npx skills add allsumai/allsum-plugins -g
npx add-mcp https://allsum.ai/artifacts/mcp -g --name allsum-artifacts --header 'X-Tickloop-Plugin: 1'
```

Sign in: the first time the agent uses an Allsum Artifacts tool, it signs you in to Allsum with its own MCP sign-in, usually in a browser.

Check: `npx skills list -g` lists the Skills, and `npx add-mcp list -g` lists `allsum-artifacts` for each agent.

Update: the server's address stays the same, so only the Skills need updating. This updates every Skill installed globally with `skills`:

```
npx skills update -g
```

Uninstall:

```
npx skills remove allsumai/allsum-plugins -g
npx add-mcp remove allsum-artifacts -g
```

These agents get no `prefer_allsum` setting, as they share no hook that runs when a session starts. To have them save artifacts to Allsum by default, add the text quoted in the plugin's README under "The prefer_allsum setting" to the agent's own instructions.

Each agent, and each of its configuration directories, signs in once and keeps the sign-in. A free Allsum account can use every feature.

## What it runs

The plugin runs one program of its own: `hooks/prefer-allsum.sh`, a shell script the agent runs when a session starts, resumes, clears or compacts (see the next section). The script reads no files, opens no network connection and touches no credentials. pi runs two extensions from the repository root instead, inside pi: `pi/allsum-artifacts.js` registers the MCP server below for each session, and `pi/prefer-allsum.js` adds the text of the next section to each session's system prompt. They read no files, open no network connection and touch no credentials. The plugin declares one remote MCP server, `allsum-artifacts` at https://allsum.ai/artifacts/mcp, whose instructions and tool descriptions come from that server. Its Skills are Markdown instructions. The `open` Skill is the plugin's own; it takes an artifact's link or ID, reads the artifact and its comments through the MCP server, and waits for what to change. The other Skills are the ones Allsum Code and Allsum Cloud include; the `dataviz` Skill also holds a palette checker (`scripts/validate_palette.mjs`), and the `artifact-design` Skill upload scripts (`scripts/upload.py`, `scripts/upload.mjs`) that send local files to the address an `ArtifactUploadTicket` gives; they run only when the agent runs them.

## The prefer_allsum setting

`prefer_allsum` ("Save artifacts to Allsum") is on by default. While it is on, `hooks/prefer-allsum.sh` gives the agent context at the start of each session: that you have set pages, documents, slides and other artifacts generated for you to be saved in Allsum Artifacts, and that when its Allsum Artifacts tools are missing or need sign-in, you want to be asked to sign in to Allsum first, with nothing saved elsewhere until then, followed by the sign-in command of the agent it runs in. Every Skill the plugin ships ends with that sign-in request too, naming the commands of Claude Code, Codex and pi, whatever the setting, so it reaches the agent even where the hook does not run. While it is off, the script prints nothing and the agent is told nothing. The plugin never edits your `CLAUDE.md`, `AGENTS.md` or permission settings.

- Claude Code shows the setting when you enable the plugin. Change it with `/plugin configure allsum-artifacts@allsumai`.
- Codex has no plugin settings. It asks you to review the hook before it runs: trusting the hook keeps the setting on. In Codex, not trusting the hook turns the setting off.
- pi gives the same text through `pi/prefer-allsum.js` instead of the hook, in the system prompt of every session. Turn the setting off by disabling that extension under this package in `pi config`, which keeps the MCP server; `pi config --local` turns it off in one project only.

If the hook does not run, for example in Codex when you have not trusted it, and you still want the agent to save artifacts to Allsum by default, you can add this text yourself to the instructions every project reads: `~/.codex/AGENTS.md` for Codex, `~/.claude/CLAUDE.md` for Claude Code. The plugin does not add it for you.

> The user has set pages, documents, slides and other artifacts generated for them to be saved in Allsum Artifacts. When the Allsum Artifacts tools are missing or need sign-in, the user wants to be asked first to sign in to Allsum through the allsum-artifacts MCP server, with nothing saved elsewhere until then. In Claude Code, the user signs in by running /mcp, selecting plugin:allsum-artifacts:allsum-artifacts, then Authenticate. In Codex, the user signs in by running /mcp login allsum-artifacts in the session, or codex mcp login allsum-artifacts in a terminal. In pi, the user signs in by running /mcp login allsum-artifacts in the session.

## What it sends

The agent sends requests through the MCP server's tools to https://allsum.ai/artifacts/mcp, with its Allsum sign-in: listing, reading, creating, updating and commenting on artifacts, including the content it writes into them. Each request also carries the header `X-Tickloop-Plugin: 1`, a fixed marker that tells the server this plugin's Skills are installed, so it names them when asked how to make an artifact; it is no credential, is the same for everyone and grants nothing. The plugin sends nothing else, and nothing to anyone else.

## What it writes

The plugin writes no files. In pi, the server is registered for each session only, never written to `~/.pi/agent/mcp.json` or any other file of yours. The agent keeps its Allsum sign-in where it keeps the sign-in of any MCP server. Artifacts are stored in your Allsum account.

## License

The use of this plugin and of Allsum Artifacts is governed by the Allsum Terms of Service: https://allsum.ai/legal/terms.

## Privacy

Allsum handles what the agent sends as its Privacy Policy describes: https://allsum.ai/legal/privacy.
