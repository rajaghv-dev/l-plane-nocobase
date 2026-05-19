# End-of-Stage Prompt Bank

Run through these before declaring a stage `completed`.

## Outcomes
- Three concrete things you can now *do* that you couldn't before?
- One belief you held at the start of this stage that you now question?
- One belief you confirmed strongly?

## Evidence
- Which validations passed? Which failed and got repaired?
- Which artifacts (files, dashboards, audit rows) prove the stage's outcomes?

## Doubts
- Top three open doubts? Each one has an owner and a next step?

## Boundaries
- Did the stage stay inside its scope per `STAGES.md`?
- Did anything spill into a future stage? Logged?

## Tooling cost
- Where did tooling slow you down? What would you change for next time?

## Next stage prep
- What is the smallest first move in the next stage?
- What permission do you need to ask for?

## Telemetry signal
- Emit `stage_completed` with `correlation_id` and `attributes.summary`.
