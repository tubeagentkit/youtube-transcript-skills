# Security policy

## Reporting a vulnerability

Please report security issues privately by email to issac@getyoutubetranscript.com rather than in a public issue. Include the affected file or script, steps to reproduce, and the impact you see. We aim to reply within 3 working days.

## Scope

This repository contains the YouTube transcript Agent Skill: `SKILL.md` and small shell scripts that call the GetYouTubeTranscript API (`https://getyoutubetranscript.com`) with your API key. The key comes from `YOUTUBE_TRANSCRIPT_API_KEY`, or from `~/.config/getyoutubetranscript/api_key` (readable only by you), the only file the scripts keep on disk. The scripts make no other network calls.

Issues with the hosted API itself can be reported to the same address.

## Handling your API key

Keep `YOUTUBE_TRANSCRIPT_API_KEY` in your environment, your agent's secret store or the key file above, never in a committed file or a chat. If a key leaks, revoke it from your dashboard at https://getyoutubetranscript.com/dashboard and create a new one.
