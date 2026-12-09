---
name: "bear-export"
description: Use when the user says "bear it", /bear-export, or asks to export, save or send Pi output to Bear as a new note, via bearcli, a .md file for import, or a bear:// URL.
---

# Export to Bear

Every note Pi creates for Bear lands in the triage inbox so the user can file it later. This skill only creates new notes; it never appends to or edits existing ones.

## Triggers

- "bear it" (alone or with a hint, e.g. "bear it: the bcli scripts") means: export the relevant content from this chat as a new Bear note.
- `/bear-export`, "export to Bear", "send to Bear" and "save to Bear" mean the same.
- If it is unclear which part of the chat to export, default to the most recent substantive answer and say so.

## Required tag

- Every note MUST end with the nested tag `#inbox/scratch` as its very last line.
- Nothing follows it: no trailing text, no other tags after it.
- Put it on the line directly after the body (or after the line of other tags), with no blank line before it.
- Write it exactly as `#inbox/scratch`: leading `#`, lowercase, no spaces, no closing `#`.
- Other tags the user asks for go on the line above it, never below.

## Front matter

Every note starts with YAML front matter:

```yaml
---
title: "<Title>"
date: <YYYY-MM-DD, today's date>
source: pi
thread: "<chat thread name>"
---
```

- `thread`: the name of the current chat if Pi knows it (from the conversation or a past-chats tool result). If not, write a short descriptive name of the conversation's topic; never invent a title and present it as the real one.
- Quote string values; escape any `"` inside them.
- The `---` lines here are YAML delimiters only; do not use `---` as a horizontal rule anywhere in the body.

## Note template

```markdown
---
title: "<Title>"
date: <YYYY-MM-DD>
source: pi
thread: "<chat thread name>"
---
# <Title>
<body in Markdown>
#inbox/scratch
```

- Title: short and descriptive, the same in front matter and the H1.
- Body: plain Markdown (headings, lists, code fences, `[[wiki links]]` for other Bear notes).

## No blank lines

- Never insert blank lines anywhere in the note: not after the front matter, not around headings, lists, tasks or paragraphs, and not before the tags. Markdown structure provides the spacing.
- Each block starts on the line right after the previous one, e.g. `## Heading` followed directly by its first list item.
- The only exception is the content inside a code fence, which is kept exactly as written.

## How to export (in order of preference)

1. **bearcli**, when it is installed on the user's Mac:
   ```bash
   bearcli create "<Title>" << 'EOF'
   <front matter, H1 and body>
   #inbox/scratch
   EOF
   ```
   `bearcli create` reads stdin when `--content` is omitted and preserves a matching H1 after the front matter. Quote the heredoc marker (`'EOF'`) so `$` and backticks in the body are not expanded.
2. **Markdown file**: write `<Title>.md` using the template above and send it to the user for File > Import in Bear.
3. **bear:// URL**: `bear://x-callback-url/create?title=<urlencoded>&text=<urlencoded>` with `#inbox/scratch` as the last line of `text`. Do not use the `tags` parameter, since Bear decides where it places those.

## Check before finishing

- The note starts with the front matter block, and `thread` is either the real chat name or clearly a topic description.
- The last non-empty line of the note is exactly `#inbox/scratch`, and it appears only once.
- The note contains no blank lines (outside code fences).
- Nothing secret or personal goes into a URL parameter.
- Tell the user which method was used and the note title.