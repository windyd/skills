## What it does

`maintain-formal-verification-skill` brings existing formal checks back in sync with the code they cover. It compares the old verification with the code changes before interpreting the rerun, so a passing check on a stale model can be identified.

## When to reach for it

Invoke `maintain-formal-verification-skill` explicitly after merges, refactors, or other changes that touched covered code and skipped its formal checks.

## Prerequisites

Use a project with a model, proof, or code-level verifier already in place. The maintainer needs access to the covered source, version history, and the commands that run the checks.

## Common questions

**What if the project's intended guarantee changed?**

The property can change when the code, tests, or recorded decisions show that the new guarantee is intentional. The maintenance report records the old and new wording and the evidence for the change.

## It's working if

- Each check has a recorded result and identifies the commits reviewed.
- The sync commit advances only for checks that were brought in line with the code and could run.
- Any reported product bug includes a counterexample the reader can follow in the implementation.

## Where it fits

This is the upkeep pass for checks established by `create-formal-verification-skill` or already maintained in the project. [Skill map](https://aihero.dev/skills-ask-matt)
