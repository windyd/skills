## What it does

`create-formal-verification-skill` checks one property of a codebase and turns the check into a project-local skill. The result records which code the check covers, the assumptions it makes, and the bounds within which the result holds.

## When to reach for it

Invoke `create-formal-verification-skill` explicitly when a race, retry sequence, state transition, or data invariant needs coverage across more cases than you can enumerate in tests.

## Prerequisites

Use a project checkout with source access and a verification tool the team can run. Tool choice depends on what the property asks about.

## Common questions

**Does a passing check cover the production code?**

That depends on what the tool checks. A model checker establishes the result for the model and its stated bounds. The generated skill maps model steps to source so a reviewer can check that the model still describes the implementation.

## It's working if

- A reviewer can find the source and read the property, assumptions, and bounds without learning the verification language.
- The documented command catches a deliberate break, and the check returns to its original result after restoring the code.

## Where it fits

Use this to establish the first check for a property. Use `maintain-formal-verification-skill` when later changes affect the covered code. For TLA+ models, the generated skill directs the next agent to use `statechart` to interpret each result. [Skill map](https://aihero.dev/skills-ask-matt)
