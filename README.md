# YouTube Transcript Agent Skill for Claude Code, Cursor & Codex 🎬

[![skills.sh](https://skills.sh/b/tubeagentkit/youtube-transcript-skills)](https://skills.sh/tubeagentkit/youtube-transcript-skills)
[![License](https://img.shields.io/badge/License-MIT-4CAF50?style=for-the-badge)](./LICENSE)
[![Website](https://img.shields.io/badge/Website-getyoutubetranscript.com-FF3B00?style=for-the-badge)](https://getyoutubetranscript.com/?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills)

> Get YouTube transcripts, search videos, browse channels, and pull playlists — from any AI agent, with no dashboard visit required to get started.

An [Agent Skill](https://skills.sh) that lets your AI agent read YouTube. Paste a video link and ask for a summary, a quote, or the moment something is said. Or have it search YouTube, browse a channel, or work through a whole playlist.

```text
You:    What is this video about? https://www.youtube.com/watch?v=jNQXAC9IVRw

Your agent fetches the transcript and answers from it:
        "All right, so here we are, in front of the elephants the cool thing about
        these guys is that they have really... really really long trunks and that's cool ..."
```

It fetches transcripts in any caption language, with timestamps when you need them, and also reads comments, video details, channel stats and playlists. Everything it can do is [listed below](#what-you-can-do). The data comes from the [getyoutubetranscript.com](https://getyoutubetranscript.com/?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills) public API.

Works with Claude Code, Cursor, Antigravity, Windsurf, Cline, Codex, and 70+ other agent runtimes via [skills.sh](https://skills.sh), and via [ClawHub](https://clawhub.ai) for OpenClaw/ClawdBot/Moltbot.

**Using the Claude app, not a coding agent?** You don't need this skill: [add our connector and sign in](#claude-app-nothing-to-install).

**Metered API: 1 credit per successful request · See [pricing](https://getyoutubetranscript.com/pricing?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills) for plans and credits · Your agent can set it up for you**

---

## Install

```bash
npx skills add tubeagentkit/youtube-transcript-skills --skill youtube-transcript
```

**OpenClaw (from [ClawHub](https://clawhub.ai/tubeagentkit/skills/youtube-transcript)):**

```bash
openclaw skills install @tubeagentkit/youtube-transcript
```

Older setups (ClawdBot/Moltbot) can use the ClawHub CLI instead: `npx clawhub@latest install tubeagentkit/youtube-transcript`.

**Agensi marketplace:** also listed at [agensi.io](https://www.agensi.io/skills/youtube-transcript-transcripts-search-channel-data) (free).

**Gemini CLI (as an extension):**

```bash
gemini extensions install https://github.com/tubeagentkit/youtube-transcript-skills
```

This also installs the [Kling AI skill](#joint-skill-with-kling-ai). To sign in through your browser instead of using an API key, install our [MCP extension](https://github.com/tubeagentkit/youtube-mcp#quick-install). Pick one of the two.

**Google Antigravity (as a plugin):**

```bash
agy plugin install https://github.com/tubeagentkit/youtube-transcript-skills
```

This also installs the [Kling AI skill](#joint-skill-with-kling-ai).

**Manual (git clone):**

```bash
git clone https://github.com/tubeagentkit/youtube-transcript-skills.git
cp -r youtube-transcript-skills/skills/youtube-transcript ~/.claude/skills/
```

**OpenCode:** OpenCode loads Agent Skills from `~/.config/opencode/skills` (global) or `.opencode/skills` (per project), so copy the skill folder there:

```bash
git clone https://github.com/tubeagentkit/youtube-transcript-skills.git
mkdir -p ~/.config/opencode/skills
cp -r youtube-transcript-skills/skills/youtube-transcript ~/.config/opencode/skills/
```

Then ask OpenCode for a YouTube transcript; on first use the skill walks you through getting an API key. (OpenCode also reads `~/.claude/skills`, so the Claude install above works for it too.)

### Claude app: nothing to install

On claude.ai or Claude Desktop, a connector gives you the same YouTube tools without a terminal or an API key:

1. Open **[Add to Claude](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=GetYouTubeTranscript&connectorUrl=https%3A%2F%2Fgetyoutubetranscript.com%2Fapi%2Fmcp%3Fsignin%3D1)**: Claude shows its form with the address filled in. Or open it yourself: **Customize > Connectors**, **+ Add**, then **Add custom connector**.
2. Check that the address is exactly `https://getyoutubetranscript.com/api/mcp?signin=1` and click **Continue**. The `?signin=1` at the end makes Claude ask you to sign in.
3. Claude shows **OAuth** as the sign-in method. Click **Add**, sign in, and click **Allow**.

Then paste a video link and ask about it. [Guide with example questions](https://getyoutubetranscript.com/integrations/claude?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills). ChatGPT can [connect it too](https://getyoutubetranscript.com/integrations/chatgpt?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills): OpenAI's [pricing page](https://chatgpt.com/pricing/) includes creating plugins on every paid plan it lists, not on Free (read 30 December 2026).

### Let your agent install the skill

> Paste this into Claude Code, Cursor, or any AI agent that supports Agent Skills:
>
> ```
> Install the youtube-transcript skill from this GitHub repo:
> https://github.com/tubeagentkit/youtube-transcript-skills
> I want to get YouTube transcripts, search YouTube, and browse channels from you directly.
> Set everything up for me, including getting an API key.
> ```
>
> The agent handles the rest — including signing you up for an API key by email, no browser or dashboard visit needed.

---

## Joint skill with Kling AI

[youtube-tutorial-to-kling-visual](./skills/youtube-tutorial-to-kling-visual/SKILL.md) turns a concept from your own YouTube tutorial into an original image or short explainer clip. The transcript stays on our side; only the brief you approve is sent to Kling.

```bash
npx skills add tubeagentkit/youtube-transcript-skills --skill youtube-tutorial-to-kling-visual
```

It needs the Kling AI Global plugin: setup guide at [kling.ai/app/mcp/guide](https://kling.ai/app/mcp/guide), plugin and skills at [klingai-tech/claude-plugin](https://github.com/klingai-tech/claude-plugin).

---

## What You Can Do

Just install and ask. No config, no code — talk to your agent in plain English.

| Task | Example Prompt |
|---|---|
| **Get a transcript** | "Summarize this video: [URL]" |
| **Find where something is said** | "At what point does this video talk about pricing? Link the moment." |
| **Search YouTube** | "Find videos about machine learning" |
| **Find a channel** | "Search YouTube for MKBHD's channel" |
| **Browse a channel** | "What has @veritasium posted recently?" |
| **Get a channel's full upload history** | "List every video @TED has ever uploaded" |
| **Get a channel's Shorts or live streams** | "Show @mkbhd's most popular Shorts" |
| **Get a channel's playlists or posts** | "What playlists does @veritasium have?" |
| **Get a channel's banner** | "Download the banner of @mkbhd" |
| **Get a channel's lifetime stats** | "When did @mkbhd start, and how many total views does the channel have?" |
| **Track channel growth** | "How have @mkbhd's subscribers and views changed over the last 30 days?" |
| **Find related videos** | "What else should I watch after this video? [URL]" |
| **Get estimated dislikes** | "How many dislikes does this video have? [URL]" |
| **Get video stats** | "How many views and likes does this video have, and when was it uploaded? [URL]" |
| **Read the comments** | "What are viewers asking in the comments of this video? [URL]" |
| **Search inside a channel** | "Search MKBHD's channel for iPhone reviews" |
| **Get playlist contents** | "List all videos in this playlist: [URL]" |
| **Research a topic** | "Find and summarize the top 5 videos about quantum computing" |
| **Bulk transcripts** | "Get transcripts for every video in this playlist" |

### A daily digest of the channels you follow

The Claude app can run a prompt on a schedule through the [connector](#claude-app-nothing-to-install). In Claude, click **Scheduled** in the left sidebar, then **New** and **Set up manually**. Paste this under **Instructions** with your own channels, keep **Daily**, pick a time and click **Create**:

```text
Use GetYouTubeTranscript. List the newest videos from @TED, @veritasium
and @3blue1brown. For each one published in the past 24 hours, get the
transcript and write three bullet points with timestamps and a link to
the video. If there is nothing new, say so in one line.
```

Scheduled tasks use connectors without asking you each time. Only a tool you set to always need approval can pause a run or be left out of it. Scheduled tasks are part of Claude's paid plans and run while your computer is asleep ([Claude Help](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-claude-cowork)).

---

## Getting an API Key: No Browser Required

Ask your agent for a transcript with no key configured, and it will:

1. Tell you the cost (1 credit per successful request; plans and credits are on the [pricing page](https://getyoutubetranscript.com/pricing?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills)) and ask for the email you'd like to use.
2. Send that email to `getyoutubetranscript.com`, which creates the account (or signs you in) and emails you a 6-digit code.
3. Once you give it the code, it gets an API key, checks it, and saves it to `~/.config/getyoutubetranscript/api_key` (readable only by you). The key is never printed in the chat.

Can't get the code (no access to that inbox, or it never arrives)? Sign up at [getyoutubetranscript.com/dashboard](https://getyoutubetranscript.com/dashboard?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills) to create a key. Then run `scripts/save_key.sh` from the skill's folder in your own terminal and paste the key at the hidden prompt. Don't paste a key into the chat.

The key file is the only file the skill keeps on disk. It doesn't touch your shell profile, and it replaces a key you already saved only when you agree (`--replace`). See [`skills/youtube-transcript/SKILL.md`](skills/youtube-transcript/SKILL.md) for the exact flow, including the two API calls involved (`POST /api/v1/signup`, `POST /api/v1/signup/verify`).

---

## Available Endpoints

All of these are documented in [`SKILL.md`](skills/youtube-transcript/SKILL.md) and wrapped by a bundled script in [`scripts/`](skills/youtube-transcript/scripts/). Base URL: `https://getyoutubetranscript.com/api/v1`.

| Endpoint | Cost | What it does |
|---|---|---|
| `GET /transcript` | 1 credit | Full transcript + title/author/thumbnail for one video, with `caption_type` (manual/auto) and the language actually returned; add `timestamps=true` for per-line `segments`, or `translate=es` (any language code) for a machine translation with timestamps kept aligned. For a video with no captions, `mode=auto` makes an AI speech-to-text transcript (3 credits per minute of video, up to 4 hours) |
| `GET /transcript/jobs` | Free | Result of an AI transcript that answered `202` with a `job_id`: poll every 5 seconds until it is done |
| `GET /transcript/languages` | 1 credit | The caption languages a video offers (manual or auto-generated) and which one a default request returns |
| `POST /batch` + `GET /batch` | 1 credit per successful video | Up to 100 videos in one call; poll for results (failed videos are never charged) |
| `GET /search` | 1 credit/page | Search YouTube for videos or channels, paginated |
| `GET /resolve` | 1 credit | Resolve a channel handle/URL/ID to its canonical channel ID |
| `GET /channel/latest` | 1 credit | Channel details + its 15 newest uploads |
| `GET /channel/videos` | 1 credit/page | Every video a channel has ever uploaded, fully paginated |
| `GET /channel/search` | 1 credit/page | Search within one channel's videos, fully paginated |
| `GET /playlist` | 1 credit/page | Every video in a playlist, fully paginated |
| `GET /credits` | Free | Remaining credit balance, plan, and rate limit for this key |

---

## Pricing

Plans, prices and credits are on the [pricing page](https://getyoutubetranscript.com/pricing?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills). Rate limits per plan are in the [API docs](https://getyoutubetranscript.com/docs?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills).

- **1 credit = 1 successful request.** Failed calls are never charged.
- `GET /credits` and `GET /transcript/jobs` are free; every other endpoint costs 1 credit per successful call, whatever the plan, except AI transcripts (3 credits per minute of video, rounded up, minimum 3; refunded automatically if generation fails).
- [View pricing / manage billing →](https://getyoutubetranscript.com/dashboard?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills)

---

## Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| `401 MISSING_API_KEY` / `INVALID_API_KEY` | No key sent, or it's wrong/revoked | Confirm `YOUTUBE_TRANSCRIPT_API_KEY` is actually set in your agent's environment, and that it starts with `sk_live_` |
| `402 PAYMENT_REQUIRED` | Out of credits | Pick a plan at the [dashboard](https://getyoutubetranscript.com/dashboard?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills) (subscribers can also buy top-ups) and don't retry the same call |
| `404 VIDEO_UNAVAILABLE` / `TRANSCRIPT_NOT_FOUND` / `TRANSCRIPT_DISABLED` | Video doesn't exist, is private, or has no captions | Confirm the video plays in a real browser first. For a video with no captions, ask again with `mode=auto` for an AI transcript. If the answer has `reason` `live_now` or `upcoming`, the stream has not ended: try again after it has |
| `422 LIVE_STREAM` / `TOO_LONG` / `AUDIO_UNAVAILABLE` | AI transcript refused: a live or upcoming stream, over 4 hours, or the audio can't be read | Not charged; nothing to retry |
| `502 AI_FAILED` | The AI transcript could not be made | Credits were refunded; retry once later |
| `404 LANGUAGE_NOT_AVAILABLE` | Rare: usually you get the track the video has instead, and `language_code` shows which one | Compare `language_code` with `requested_language`, or omit `language` |
| `429 RATE_LIMITED` | Too many requests for your plan tier | Back off — don't hammer it in a retry loop |
| `429 UPSTREAM_RATE_LIMITED` | Temporary capacity limit on our side, not your plan's limit | Retry with back-off (no `Retry-After` header); not charged |
| `503 UPSTREAM_UNAVAILABLE` | Temporary problem reaching YouTube | Safe to retry after a short delay; not charged |
| `504 UPSTREAM_TIMEOUT` | YouTube took longer than 25 seconds to answer | Safe to retry after a short delay; not charged |

Two more things worth knowing:

- **Signup email never arrives.** Check spam first. Disposable/throwaway email domains are rejected outright with a clear error — use a real address.
- **Timestamps are opt-in.** `GET /transcript` returns the full spoken text as one string. Add `timestamps=true` to also get `data.segments` (`start`, `duration`, `text` per caption line, in seconds). Same credit cost, larger response, so your agent only asks for it when you want timestamps, quotes or chapters.

---

## FAQ

**Do I need a Google YouTube Data API key?**
No. This replaces the need for a Google Cloud project, API key, and quota management entirely — signup here is free and instant.

**Which endpoint should I use for a whole channel's videos?**
`channel/latest` if you just want recent uploads (1 credit). `channel/videos` if you want the complete upload history, paginated.

**Can I search inside just one channel, not all of YouTube?**
Yes — `channel/search` does exactly that, with the same pagination convention as everything else here.

**Is there an MCP server version of this too?**
Yes — see [tubeagentkit/youtube-mcp](https://github.com/tubeagentkit/youtube-mcp) for direct integration with Claude, ChatGPT, Cursor, and any other MCP-compatible client, including full OAuth 2.1 sign-in (no API key needed at all).

---

## Also available as a REST API

Building an app instead of an agent skill? The exact same backend is a plain JSON REST API — see [`SKILL.md`](skills/youtube-transcript/SKILL.md) for the full endpoint reference, or the [dashboard](https://getyoutubetranscript.com/dashboard?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills) to get a key directly.

## Without an agent

The same transcripts are available in the browser:

- [YouTube Shorts transcript](https://getyoutubetranscript.com/youtube-shorts-transcript): paste a Shorts link, get the text
- [YouTube transcript search](https://getyoutubetranscript.com/youtube-transcript-search): find where a word is said in a video
- [YouTube to notes](https://getyoutubetranscript.com/youtube-to-notes): study notes with a timestamped section per topic

## Disclosure

getyoutubetranscript.com is an independent product and is not affiliated with or endorsed by YouTube or Google.

## Contributing

Issues and PRs welcome.

## Related projects

Other ways to use the [GetYouTubeTranscript API](https://getyoutubetranscript.com/?utm_source=github&utm_medium=readme&utm_campaign=youtube-transcript-skills):

- [youtube-transcript-api](https://github.com/tubeagentkit/youtube-transcript-api): YouTube Transcript API docs, endpoint reference, OpenAPI spec and examples in curl, Python, JavaScript, Go and PHP
- [youtube-transcript-api-python](https://github.com/tubeagentkit/youtube-transcript-api-python): YouTube Transcript API SDK for Python
- [youtube-transcript-api-node](https://github.com/tubeagentkit/youtube-transcript-api-node): YouTube Transcript API SDK for Node.js / TypeScript
- [youtube-mcp](https://github.com/tubeagentkit/youtube-mcp): Remote YouTube MCP server for Claude, ChatGPT, Cursor and VS Code
- [youtube-transcript-cursor-plugin](https://github.com/tubeagentkit/youtube-transcript-cursor-plugin): YouTube Transcript Cursor plugin bundling the MCP server, skills, commands and a research agent
- [n8n-nodes-getyoutubetranscript](https://github.com/tubeagentkit/n8n-nodes-getyoutubetranscript): YouTube transcript n8n community node, also usable as an AI Agent tool

Comparing options, including other tools: [awesome-youtube-transcripts](https://github.com/tubeagentkit/awesome-youtube-transcripts) lists libraries, hosted APIs, MCP servers and speech-to-text tools for YouTube transcripts.

## License

MIT — see [LICENSE](./LICENSE).
