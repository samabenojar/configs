# Local and cloud model routing

Use the configured cloud model by default. It remains the authority for complex,
high-stakes, long-context, or multi-file work: architecture, difficult debugging,
production decisions, security review, and final validation.

Use `ollama/gpt-oss:20b` for bounded work when privacy, offline operation, or API
cost matters: summarisation, classification, drafting, repository orientation,
small mechanical edits, and private source material. Treat local output as a
draft when an error could affect production, money, security, or data integrity.

Never send content to a cloud provider after the user requests local-only or says
the content is private. If the local model cannot complete such work, stop and
state the limitation; do not silently fall back to cloud. A local model does not
make external tools private: web search, remote APIs, hosted databases, and
telemetry may still transmit data.

## Starting OMP

Local-only session:

```sh
omp --model ollama/gpt-oss:20b --thinking medium
```

Cloud session using the configured default:

```sh
omp
```

Cloud-primary session with the local model assigned to OMP's fast role:

```sh
omp --smol ollama/gpt-oss:20b
```

The hybrid command makes the local model available for work routed to the
`smol` role; it does not guarantee that every secondary operation is local.
Use a local-only session when transmission boundaries matter.

Before a local session, ensure the Ollama server is running. Start it with
`ollama serve` in a separate terminal when it is not already running.
This laptop runs `gpt-oss:20b` on CPU and currently gives WSL about 15 GiB RAM,
so keep local requests bounded and avoid concurrent resident models. For larger
OMP contexts, raise WSL to 24 GiB before increasing Ollama's context allocation.
Inspect actual allocation with `ollama ps` rather than assuming the model's
advertised maximum.

## Hand-write mode

When the current repo's AGENTS.md or CLAUDE.md contains `Hand-write mode: on`, read skill://handwrite-drills before generating any Python or Rust code and follow it. In other repos, use the skill only when the user asks to enable hand-write mode or asks whether a construct is covered by the drills.

## Commits and pushes

Never add a `Co-authored-by: Claude` trailer, a "Generated with Claude" line, or any other AI attribution to commit messages, PR bodies, or pushes. Write commit messages as plain subject and body only.
