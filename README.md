# search-tutor

An AI tutor skill for anything you want to learn about: a current event, what an acronym means,
how one thing relates to another. Name the topic and how deep to go, and it searches the web,
builds a lesson plan sized to that depth from the sources it read, then teaches it, citing a
source for every claim.

It is a single `SKILL.md` in the open Agent Skills format, so it works in Claude (claude.ai,
desktop, Claude Code), OpenAI Codex and Google Antigravity, and its text works as instructions in
any chat app with web search, including Gemini.

## Four levels of detail

| Level | Roughly | What you get |
|---|---|---|
| **Brief** | 2 minutes | the answer, why it matters, one line of context |
| **Explainer** | 10 minutes | 3 to 5 short sections, a diagram, a question or two after each |
| **Video essay** | 25 to 40 minutes | a story in 5 to 8 parts with visuals and a pause-and-think question at each turn |
| **Textbook** | several lessons | a curriculum, then short textbook sections with question loops and a progress map |

Say "quick", "like a 20-minute YouTube essay" or "teach me properly" and it picks the level; if
you don't say, it asks.

## How it researches

* **Primary sources first:** the official statement, the paper, the data, the law. Then reputable
  reporting. Two independent sources for every key claim, and disagreements are shown, not hidden.
* **Anything not from the sources is labelled** "Background (not from the sources; may be out of
  date)".
* **Current events** open with "As of <date>" and sort what was found into confirmed, reported,
  and disputed or unknown, with each side's position in its own words.
* **Terms and acronyms** get every common expansion, the one your context points to, an example
  and the terms it is confused with.
* **Relations** name the kind of link (causes, is part of, competes with...), draw it, and show
  where it holds and where it breaks.

## How it teaches

Above Brief level you do much of the thinking. It asks what you already know first, then teaches
in short sections that always run the same way: a prediction for you to make, the theory, then
questions one at a time. A wrong answer gets a short bit of theory aimed at what you missed and
the same question again, then one new question; answers are marked on the idea, not the wording.
Plans are condensed before you see them, with nice-to-know parts marked optional. At Textbook level a map tracks each idea from 0
(new) to 5 (could teach it), and a lesson closes only when every idea is at 4. Say "show
progress", "harder", "easier", "just tell me" or "save state" at any time.

It keeps a small record (default folder `search-tutor/`): a note per lesson with its sources, and
a list of the key ideas. It quizzes you only when you ask; then it re-checks current-event facts
older than 30 days before quizzing, and teaches the update if the story has moved.

## Install

**Claude (claude.ai, desktop app):** zip the `search-tutor` folder and upload it under Settings,
Capabilities, Skills. Then say "teach me about <topic>, explainer level".

**Claude Code:** copy the `search-tutor` folder to `~/.claude/skills/`.

**Codex (CLI, IDE, app):**

```powershell
# Windows
git clone https://github.com/mat-1-0/search-tutor; powershell -ExecutionPolicy Bypass -File search-tutor\install.ps1
```

```bash
# macOS / Linux
git clone https://github.com/mat-1-0/search-tutor && sh search-tutor/install.sh
```

This copies the skill to `~/.agents/skills/`, the user-level folder Codex reads. Restart Codex
and call it with `$search-tutor`. Add `-Claude` / `--claude` to also install it for Claude Code.

**Gemini:**

* *Antigravity (IDE, CLI):* run the installer above with `-Gemini` (Windows) or `--gemini`
  (macOS / Linux). It copies the skill to `~/.gemini/config/skills/` (every Antigravity product)
  and `~/.gemini/antigravity-cli/skills/` (the CLI).
* *Gemini app (web, phone):* open Customize, then Skills, create a skill and paste `SKILL.md` as
  its instructions. Save the lesson notes it hands back yourself.

**Any other chat app with web search:** paste `SKILL.md` into a project's instructions.

## See also

[course-tutor](https://github.com/mat-1-0/course-tutor), for learning a subject from your own
course notes, with exam-prep drills.

## Credits

The question loops, progress levels and commands are adapted from Jane Street's
[socratic-tutor](https://github.com/janestreet/agent_skills) skill (MIT).
