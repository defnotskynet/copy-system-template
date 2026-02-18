# Copy System Template

An AI-powered copywriting system built for Claude Code (and adaptable to Goose or other AI coding agents). Designed for a principal-level copywriter or content designer managing multiple brands.

This is a portable template — fill in your company's brands, products, and style guides to get a fully operational copy production system.

## What this system does

- **Writes** ad copy, web copy, UX copy, email copy, and product launch packages
- **Reviews** copy against brand voice, mechanics, terminology, accessibility, and compliance
- **Generates** creative briefs from loose inputs (Slack messages, bullet points, rough drafts)
- **Monitors** industry culture for campaign angles and authentic language
- **Runs autonomously** — the `intern` agent goes from source doc to final deliverables without stopping

## System architecture

### Knowledge Layer — what you know

| Directory | Purpose |
|-----------|---------|
| `brands/` | Brand voice, style guides, and brand-level product context |
| `products/` | Product specs, PRDs, and feature context by initiative |
| `narrative/` | Cross-brand positioning and narrative architecture |
| `compliance/` | Legal and regulatory framework for copy |
| `competitors/` | Competitive copy, positioning, and counter-messaging |
| `glossaries/` | Industry terminology and language rules |

### Production Layer — what you make

| Directory | Purpose |
|-----------|---------|
| `write/` | Ad copy agent (SA360, Meta, X, TikTok) |
| `ux/` | Product/UX copy agent |
| `web/` | Web/marketing copy agent |
| `email/` | Email marketing agent |
| `brief/` | Creative brief generation |
| `review/` | Copy review and QA |
| `launch/` | Product launch copy workflow (PRD to multi-surface copy) |

### Intelligence Layer — what you learn

| Directory | Purpose |
|-----------|---------|
| `culture/` | Industry culture monitoring, daily digests, narrative tracking |
| `learnings/` | What worked, what didn't, patterns from shipped copy |

### Operations Layer — how you work

| Directory | Purpose |
|-----------|---------|
| `input/` | Staging area for incoming work — briefs, Figma content, requests |
| `output/` | All generated work |
| `campaigns/` | Active/upcoming work tracker |
| `intern/` | Autonomous pipeline (doc to brief to copy to review) |
| `templates/` | Output format templates (CSV, brief, messaging house) |
| `examples/` | Shipped copy and past campaign reference |
| `journal/` | Session development notes |

## Setup for a new company

### 1. Add your brands

Create a directory under `brands/` for each brand. Add a `style-guide.md` covering:
- Brand voice and tone (with examples)
- Preferred terms and words to avoid
- Capitalization and punctuation rules
- Channel-specific rules (if any)

See `brands/brand-a/style-guide.md` for the expected format.

### 2. Add product context

For each product or feature you write about, create a directory under `products/` with a `context.md` file. This gives agents the background they need to write accurately.

### 3. Fill in the knowledge layer

- `glossaries/terminology.md` — Industry-specific terminology rules
- `compliance/copy-compliance.md` — Legal and regulatory guardrails for your industry
- `narrative/cross-brand-positioning.md` — How your brands relate to each other
- `competitors/overview.md` — Competitive landscape and counter-positioning

### 4. Add examples

Drop shipped copy into `examples/`. The more real examples agents have, the better they remix existing patterns instead of inventing from scratch.

### 5. Set up shell aliases (optional)

Add aliases to your shell config for quick access:

```bash
alias write="cd ~/copy-system-template/write && claude"
alias review="cd ~/copy-system-template/review && claude"
alias brief="cd ~/copy-system-template/brief && claude"
alias ux="cd ~/copy-system-template/ux && claude"
alias web="cd ~/copy-system-template/web && claude"
alias email="cd ~/copy-system-template/email && claude"
alias launch="cd ~/copy-system-template/launch && claude"
alias intern="cd ~/copy-system-template/intern && claude"
alias culture="cd ~/copy-system-template/culture && claude"
```

### 6. Set up culture monitoring (optional)

Edit `culture/monitor/scan.sh` with your system directory path. Set up a daily cron job or launchd plist to run the scan automatically.

## How to use

Each agent has its own directory with a `CLAUDE.md` file. Open Claude Code in that directory to activate the agent:

| Task | Directory |
|---|---|
| Write ad copy | `write/` |
| Write UX/product copy | `ux/` |
| Review copy | `review/` |
| Create a brief | `brief/` |
| Write web/marketing copy | `web/` |
| Product launch copy package | `launch/` |
| Full pipeline (doc to brief to copy to review) | `intern/` |
| Industry culture research & monitoring | `culture/` |
| Write & review marketing emails | `email/` |

Or use Goose recipes: `goose run --recipe recipes/[name].yaml`

## Key design decisions

- **Agents don't reliably read referenced files** — all critical instructions are embedded directly in each agent's CLAUDE.md, not referenced via links
- **Output always goes to files** — agents save structured output to `output/`, never dump long copy into the terminal
- **Remix, don't reinvent** — agents build from existing value prop libraries and examples rather than creating new messaging from scratch
- **Flag, don't guess** — when something might be off-brand or compliance-sensitive, agents flag it rather than guessing

## Adapting to other AI tools

This system is built for Claude Code but the architecture is portable:
- **Goose**: Use the `.goosehints` file and `recipes/` directory
- **Cursor / Windsurf / other editors**: The `CLAUDE.md` files work as system prompts
- **Any LLM with file access**: The directory structure and knowledge layer work with any agent that can read files
