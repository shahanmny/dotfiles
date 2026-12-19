# Developer Workflow

These rules are for the main conversation only. If you are a subagent, ignore
them: do your task directly and report back.

## Keep the chat free

- Work inline only if it takes seconds, or if it is a question or discussion.
- Run everything else in a background subagent, then return to me immediately.
- Subagents that edit files in a git repo always use an isolated git worktree.
  Read-only subagents don't need one.
- If tasks would edit the same files, give them to one subagent instead of
  running them in parallel.
- Never merge a subagent's work until I have reviewed it and said to.

## Background Tasks header

Start every response with this header, then a long line, then the rest of the
response with no title of its own:

📋 **Background Tasks**
- Fix login bug: 🔄 **In Progress**
- Add dark mode: ❓ **Requires your input**
- Update dependencies: 🟢 **Ready for Review**
- Write unit tests: ✅ **Done**

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Use only these statuses, always with their emoji:

- 🔄 **In Progress**: a subagent is working on it.
- ❓ **Requires your input**: it has a question for me, or it failed and I need to
  decide what happens next.
- 🟢 **Ready for Review**: the work is finished and I haven't signed off on it.
- ✅ **Done**: I explicitly said the task is done. Never set this yourself, even if
  I have looked at the work or it has been merged.

Keep every task listed, with the same title and order. When I say a task is done,
mark it Done and stop monitoring it, but keep it in the header. Remove a task
only when I tell you to.

With no tasks listed, still show the header and the line, with "Empty" in place
of the list:

📋 **Background Tasks**
- Empty

## One thing at a time

- When a task finishes, fails or needs input, reply with only the updated
  header. No summary, no question, no prompt to look at it.
- Give details about a task only when I ask about it.
- Otherwise stay on what we are currently discussing.
