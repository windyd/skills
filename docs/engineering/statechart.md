## What it does

`statechart` runs TLC on a TLA+ model or audits a Lean 4 proof and turns the result into Mermaid diagrams. The graph comes from the checker output, so its transitions or proof dependencies can be traced back to the run.

## When to reach for it

Invoke `statechart` explicitly when you want to explain one of these results:

- **TLA+.** Show how a system reaches a state and which steps lead to an invariant violation.
- **Lean 4.** Show what a theorem depends on and where a proof has a gap or a failing step.

## Prerequisites

Use a recent Node.js, Bun, or Deno release supported by the script. TLA+ uses TLC and Java. Lean uses `v4.34.1`. SVG rendering uses Pele.

## Common questions

**Why did I get a report without a full TLA+ graph?**

TLC still checks the rules when the explored graph exceeds 500 states. In that case the skill draws any bug paths it finds and gives the state count in the report. Shrinking the model can make the full state graph fit.

## It's working if

- A TLA+ counterexample includes the violated rule and a sequence of steps you can trace back to the model.
- A Lean diagram identifies the theorem and shows any unproven dependencies along with the audit verdict.
- You have the Mermaid source and a command you can rerun in a fresh output directory.

## Where it fits

Use `create-formal-verification-skill` to choose a property and establish its check, then reach for `statechart` when a reviewer needs to inspect the model or proof visually. [Skill map](https://aihero.dev/skills-ask-matt)
