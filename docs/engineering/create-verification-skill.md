## What it does

`create-verification-skill` sets up a project-local skill that an agent can use to drive the real app and capture observable results. It rehearses one mapped journey from launch to teardown, then checks that the evidence survives cleanup.

## When to reach for it

Invoke `create-verification-skill` explicitly when a project needs a repeatable way to check its UI, CLI, or API through the interfaces its users rely on.

## Prerequisites

Use a checkout where the app can run and the agent can exercise at least one feature with the available tooling and test data.

## The feature map

The feature map records how to reach each feature, how to drive it, and what proves it worked. A second agent can pick up a mapped journey and reproduce the result from a known starting state.

## Common questions

**Does the first run prove the whole feature map?**

The first run covers one mapped feature and proves that launch, health checks, driving, evidence capture, and teardown work together. Judge the journey by the behavior it asserts. A page load or successful exit can still happen when the feature is broken. [Example from the upstream issue tracker](https://github.com/cursor/plugins/issues/1271)

**Can it use the tools the project already has?**

Yes. It starts with existing browser, terminal, or API tooling and reuses what can exercise the real user path. Keep automated tests for repeatable assertions and use the generated skill to gather evidence about live behavior. [Upstream discussion on automated tests](https://github.com/cursor/plugins/issues/1245)

## It's working if

- You can launch a usable instance and verify its identity and health before driving it.
- One mapped journey produces evidence of the action and its observable result.
- After teardown, the instance and its scratch state are gone and the evidence is still available.

## Where it fits

Use this for initial verification setup and invoke `maintain-verification-skill` to audit the resulting skill as the app changes. If a mapped journey exposes a bug, [diagnosing-bugs](https://aihero.dev/skills-diagnosing-bugs) can use that journey to build a repeatable failure. See [ask-matt](https://aihero.dev/skills-ask-matt) for related engineering workflows.
