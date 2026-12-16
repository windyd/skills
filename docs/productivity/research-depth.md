## What it does

`research-depth` keeps an investigation focused on one question. You identify the strongest result already known and the single finding that would take it further. Each new test follows from the evidence so far.

## When to reach for it

Type `/research-depth`, or let the [agent](https://www.aihero.dev/ai-coding-dictionary/agent) pick it up when an investigation or a series of experiments starts to branch.

- Use `research-depth` when you have a hypothesis and need to decide what to test next.
- Use [research](https://aihero.dev/skills-research) when you want a background investigation that leaves you a cited Markdown file.

## Finding the edge

Suppose a cache cuts average latency in half. Does it also help the slowest requests? Compare the 99th percentile with and without the cache under the same workload. If the slowest requests all miss the cache, the next question is what those misses have in common. Other performance ideas can wait.

## Common questions

**What if the experiment rules out my idea?**

Report the observation that ruled it out and the conditions under which it held. If the test was inconclusive, explain what prevented a stronger conclusion.

## It's working if

- You can state the question in one sentence and identify what was already known.
- You can point to the observation that prompted the next test.
- The report opens with the finding and its evidence, or the precise limit of what you could establish.

## Where it fits

`research-depth` is a standalone skill. A briefing from [research](https://aihero.dev/skills-research) can help you locate the strongest existing result before you test an idea. See [ask-matt](https://aihero.dev/skills-ask-matt) for the full map.
