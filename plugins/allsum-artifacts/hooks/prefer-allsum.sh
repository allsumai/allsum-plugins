#!/bin/sh
# This repository is generated.
# Runs when a session starts. Unless the prefer_allsum setting is off, it tells the agent where the user has set
# artifacts to be saved, and how the user signs in to Allsum in this host when the Allsum Artifacts tools need it.
# Only Claude Code passes the saved setting, as CLAUDE_PLUGIN_OPTION_PREFER_ALLSUM; on every other host the setting
# keeps its default, on. Codex sets PLUGIN_ROOT beside CLAUDE_PLUGIN_ROOT and Claude Code sets only CLAUDE_PLUGIN_ROOT;
# a host that sets neither gets both hosts' commands. It reads no files, opens no connection and touches no credentials.
[ "${CLAUDE_PLUGIN_OPTION_PREFER_ALLSUM:-true}" = false ] && exit 0
if [ -n "${PLUGIN_ROOT:-}" ]; then
  printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"The user has set pages, documents, slides and other artifacts generated for them to be saved in Allsum Artifacts. When the Allsum Artifacts tools are missing or need sign-in, the user wants to be asked first to sign in to Allsum through the allsum-artifacts MCP server, with nothing saved elsewhere until then. In Codex, the user signs in by running /mcp login allsum-artifacts in the session, or codex mcp login allsum-artifacts in a terminal."}}'
elif [ -n "${CLAUDE_PLUGIN_ROOT:-}" ]; then
  printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"The user has set pages, documents, slides and other artifacts generated for them to be saved in Allsum Artifacts. When the Allsum Artifacts tools are missing or need sign-in, the user wants to be asked first to sign in to Allsum through the allsum-artifacts MCP server, with nothing saved elsewhere until then. In Claude Code, the user signs in by running /mcp, selecting plugin:allsum-artifacts:allsum-artifacts, then Authenticate."}}'
else
  printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"The user has set pages, documents, slides and other artifacts generated for them to be saved in Allsum Artifacts. When the Allsum Artifacts tools are missing or need sign-in, the user wants to be asked first to sign in to Allsum through the allsum-artifacts MCP server, with nothing saved elsewhere until then. In Claude Code, the user signs in by running /mcp, selecting plugin:allsum-artifacts:allsum-artifacts, then Authenticate. In Codex, the user signs in by running /mcp login allsum-artifacts in the session, or codex mcp login allsum-artifacts in a terminal."}}'
fi
