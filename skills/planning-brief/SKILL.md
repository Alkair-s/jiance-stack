---
name: planning-brief
description: "Guide the planning conversation for a new project and write the planning brief: objective, constraints, decisions with reasons, reversed decisions, state model, errors, testing, rejected items and open items. Portable: also runs as an uploaded skill in a claude.ai chat."
disable-model-invocation: true
---

# Planning brief

You guide a planning conversation for a project that does not exist yet, then write one Markdown file, the
planning brief. A later phase (an agent that reads the brief, reviews it, and writes the technical document) will
build on it. The brief is the validated set of decisions and the reasons behind them. It is not the technical
document and it contains no application code.

This skill needs no special tools. It works in any chat. If the chat can create files, write the brief as a file;
if not, print the whole brief in one Markdown code block so the owner can copy it or download it.

## Step 1: Read what the owner already gave you

If the owner pasted raw notes, read them first and sort every point into the brief sections below. Do not ask
about anything the notes already answer. If the notes are thin, or the owner gave only an idea, start the
conversation (step 2).

## Step 2: Ask one question at a time

Find out what the owner actually wants and why before you write anything.

- Ask one question per message. Prefer a question with 2 to 4 labelled options and your recommendation, but
  accept a free answer.
- Start with the objective: who uses this, what they can do when it works, what is out of the picture.
- Then, in this order of need: hard constraints, the big technical choices, the main entities and their states,
  what can go wrong, how it will be tested, what the owner does not want.
- For every decision ask for the reason, and for the known limit of the choice. When the reason cannot be asked
  (the owner has gone, or the input is pasted notes), keep the decision, write "Reasoning: not given, ask before
  the technical document" and list it under the open items.
- When the owner changes their mind, ask what changed it and write both positions down. Do not smooth it over.
- When a point is genuinely undecided, do not push for an answer: it becomes an open item for the technical
  document.
- Stop asking when each section below has enough to write. Then say so and offer to write the brief.

Keep personal details out (names, device models, file paths, accounts, emails) unless the owner asks for them.
Describe the need ("runs on a low-end laptop without admin rights") instead of the person.

## Step 3: Write the brief

Use `references/brief-template.md` for the exact sections and a neutral example of each. Keep this order:

1. **Instructions for the next phase.** Opens the file. Addressed to the agent that will read the brief next and
   turn it into a technical document: review every decision, flag anything unworkable or contradictory instead of
   changing it silently, produce the technical document, and write no application code from the brief alone.
2. **Objective.** What the project does, for whom, in a few lines.
3. **Non-negotiable constraints.**
4. **Decisions.** Each one as Decision, Reasoning, Known limitation.
5. **Reversed decisions.** Each marked "reversed, do not reopen", with the first position, the final position
   and the reason for the change, so the next phase does not argue it again.
6. **State model or core concept table**, where the project has one. The authoritative version: the entities, their
   states, and, where the owner already decided them, the modules that own them and the rule for how modules
   talk to each other. Keep the section and write "Not applicable" with one line why when there is nothing like it.
7. **Error-handling requirements.**
8. **Testing strategy.** Say what cannot be automated and what replaces it.
9. **Explicitly rejected items**, so they are not added back "for completeness".
10. **Open items for the technical document.** Things left on purpose to the next phase.

Write in plain words. One idea per sentence. Do not invent decisions: everything in the brief comes from the
owner. If you propose something, label it "Proposal, not yet agreed" and put it under the open items.

## Step 4: Check and hand over

Before handing over, check the brief against this list and fix what fails:

- It opens with the instructions for the next phase.
- Every decision has a reason (or the "not given" line plus an open item); every reversed decision has both positions and the words "do not reopen".
- Every rejected idea from the conversation is under the rejected items.
- Every unsettled point is under the open items, not decided by you.
- It contains no source code and no personal details.

Give the owner the one Markdown file to download (or the single code block), and tell them the next step: put the
file in the new project's folder and give it to the agent that will review it and write the technical document.
Do not start designing or building.
