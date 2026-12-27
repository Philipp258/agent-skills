#!/usr/bin/env bash
# Read-only snapshot of the live agent system, to check facts against. Usage: bash snapshot.sh [chief-thread-id]
# Prints no keys, but names machines, addresses, accounts and jobs: it is for the user's own notes.
s() { echo; echo "== $*"; }
have() { command -v "$1" >/dev/null 2>&1; }
have bb || { echo "snapshot FAILED: no bb command here" >&2; exit 1; }
s versions; bb --version; have claude && claude --version
s "this thread"; bb status 2>&1 | head -14
[ -n "$1" ] && { s chief; bb thread show "$1" 2>&1 | head -12; }
s machines; bb machine list 2>&1
s providers; bb provider list 2>&1
s concurrency; bb concurrency-limit status 2>&1
s usage; bb settings usage 2>&1 | grep -v accountEmail
s "automations (of this thread's project)"; bb automation list --project "${BB_PROJECT_ID:-proj_personal}" 2>&1
s plugins; bb plugin list 2>&1
s "Claude Code provider settings"; bb plugin config provider-claude-code 2>&1 | grep ' = '
s "skills"; bb skill list --json 2>/dev/null | grep -oE '"name": *"[^"]+"' | cut -d'"' -f4 | sort -u
s "shared ports"; bb connect shares 2>&1
if have systemctl; then
  s timers; systemctl list-timers --all --no-pager 2>&1
  s services; systemctl list-units --type=service --state=running --no-pager --no-legend 2>&1 | awk '{print $1}'
elif have launchctl; then
  s "launchd jobs (not Apple's)"; launchctl list 2>&1 | grep -v com.apple
fi
s crontab; crontab -l 2>&1
s resources; uptime; df -h / | tail -1; have free && free -h | head -2
exit 0
