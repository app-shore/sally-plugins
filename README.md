# Sally plugins for AI assistants

Sally is the AI-native TMS that does the work. These bundles connect an AI assistant to a fleet's
own Sally account at `https://api.heysally.online/api/v1/mcp`.

- `sally/` is the Claude plugin (chat, Cowork and Claude Code): the Sally connector plus the
  skills in `sally/skills/`.
- `sally-chatgpt/` is the ChatGPT plugin's manifest, sign-in settings, review test cases and
  icon. `build-chatgpt-zip.sh` adds the same skills and writes the ZIP OpenAI's portal takes to
  `dist/` (not committed).
- `.claude-plugin/marketplace.json` lets Claude Code install straight from the public copy of
  this folder: `/plugin marketplace add app-shore/sally-plugins`, then `/plugin install sally@sally`.

## Skills

One skill per job, so the assistant reads only what the question needs. Each skill's short
description is always in view; its body is read when the question matches.

| Skill              | When it is read                                                     |
| ------------------ | ------------------------------------------------------------------- |
| `sally-fleet`      | Any Sally task: look it up, confirm changes in two steps, the words |
| `sally-dispatch`   | Where a load is, late loads, who can cover, assigning               |
| `sally-billing`    | Ready to invoice, sending, unpaid, payments, factoring              |
| `sally-driver-pay` | Settlements, what a driver earned, approving pay                    |
| `sally-compliance` | Hours of service, expiring papers, Shield, FMCSA standing, IFTA     |

Skills name real tools. When a tool is renamed or removed, change the skill in the same pull
request. Skills must not name an assistant (the build refuses "Claude" in them), so the same
files serve both.

## Checking and releasing

```bash
claude plugin validate plugins
plugins/build-chatgpt-zip.sh
```

This folder is edited in the private `app-shore/sally` repository. The workflow
`release-plugins.yml` checks it on every pull request and, on `main`, copies it to the public
`app-shore/sally-plugins`. Listing words and submission steps are in
`docs/technical/ai-directory-listing.md` of the private repository.
