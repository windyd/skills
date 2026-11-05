## What it does

`sharpen` rewrites a task so it asks for stronger work within the same scope. It makes the task deeper: closer to the original evidence, more specific about methods, and clearer about how the result can be checked.

The output is a revised prompt, preceded by an explanation of what a top professional would bring to the task. Choices that belong to you stay open.

## When to reach for it

You invoke this by typing `/sharpen`; the [agent](https://www.aihero.dev/ai-coding-dictionary/agent) won't reach for it on its own. Give it the task you want to improve, or point it at one already in the conversation.

- **You have a task, but its approach or standard of evidence feels shallow:** use `sharpen` to improve the request before work begins.
- **You need to work through unresolved decisions in a plan:** use [grill-me](https://aihero.dev/skills-grill-me) for a conversation that explores those decisions.

## Depth within the same scope

A stronger task names the material to examine, the methods to use, and the evidence that would establish whether the result is right. For a task about a failing test, that might mean starting with the failure output and a reproducible case, then checking the diagnosis against an experiment. The deliverable stays focused on the original failure.

This makes the rewritten prompt useful to review: you can see what additional rigor buys you before committing to the work.

## Common questions

**Does it carry out the rewritten task?**

Its deliverable is the rewritten prompt. You decide when to use it and which open choices to settle first.

**Can I use it outside software work?**

Yes. The same questions apply to research, writing, analysis, and other tasks where the starting material, method, and standard of evidence matter.

## It's working if

- The rewritten prompt still targets the original task, with no unrelated deliverables added.
- It names concrete starting material and methods you can act on.
- It identifies a check beyond either participant simply agreeing with the answer.
- Your unresolved choices remain visible for you to decide.

## Where it fits

`sharpen` is a standalone you can use before starting a task. [Grill-me](https://aihero.dev/skills-grill-me) is useful when improving the request reveals decisions that need a longer conversation. For the repository's other workflows, see [ask-matt](https://aihero.dev/skills-ask-matt).
