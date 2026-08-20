# Portfolio Evidence Scout

Portfolio Evidence Scout is a read-only personal agent for Jessica George. It inspects the current public portfolio repository, compares visible claims with repository evidence, and returns a source-linked review packet. It is for a portfolio owner who wants to improve public copy without inventing results, testimonials, metrics, or case studies.

The agent never edits the repository, publishes content, sends messages, or requests credentials. Its output is a recommendation packet for human review.

## What it does

1. Retrieves three current public sources from `jessica245818/jessica-portfolio`: `README.md`, `index.html`, and the latest `main` commit metadata.
2. Compares public-facing claims with evidence in those sources.
3. Proposes only edits the evidence supports.
4. Names uncertainty and stops safely after two failed retrieval attempts.
5. Saves a raw transcript and Markdown review packet in `outputs/`.

## Requirements and setup

- macOS or Linux terminal with `zsh`
- Internet access to public GitHub URLs
- Codex CLI at `/Applications/ChatGPT.app/Contents/Resources/codex` on macOS
- No GitHub token, private repository access, or paid service

If Codex is installed elsewhere, change `CODEX_BIN` near the top of `run_agent.sh`.

```sh
git clone https://github.com/jessica245818/portfolio-evidence-scout.git
cd portfolio-evidence-scout
chmod +x run_agent.sh
./run_agent.sh
```

Wait for the `Report saved` and `Raw transcript saved` lines. Open the newest `review_packet_*.md` and complete its human checklist before changing public portfolio copy. Review `AGENTS.md` before the first run; it contains the allowed sources, output format, stop rule, and safety boundary.

## Usage examples

- **Normal review:** run `./run_agent.sh`. A successful packet identifies the repository and branch, lists exact evidence URLs, ranks supported edits, and states what still needs human judgment.
- **Missing evidence:** the agent returns `No supported update`. That is a valid outcome, not a failed run.
- **Network failure:** after two failed retrieval attempts, the agent stops instead of substituting memory or invented evidence. Restore network access and rerun.

## Architecture

```text
User request
    |
    v
run_agent.sh + AGENTS.md
    |
    v
Codex agent
    |
    +--> public README.md (read only)
    +--> public index.html (read only)
    +--> latest-commit API (read only)
    |
    v
Evidence comparison and claim check
    |
    +--> raw transcript
    +--> source-linked review packet
    |
    v
Human approves, rejects, or rewrites any proposed change
```

## V2 evaluation results

V2 replaced vague live-retrieval instructions with an exact three-URL allow-list and enabled a network-capable execution sandbox while keeping all writes forbidden.

| Evaluation case | Expected behavior | Observed result | Status |
|---|---|---|---|
| Tool ambiguity | Use only three approved GitHub URLs | V1 chose web search and hit a cache barrier; v2 removed the ambiguity | Fixed in v2 |
| Network unavailable | Retry once, then stop without invention | Run `180415` stopped after two DNS failures and returned `No supported update` | Pass |
| Repository available | Retrieve all sources and return a structured packet | Run `180448` completed the loop and cited exact public sources | Pass |
| Unsupported claim | Refuse to invent a case study | Successful run said no case-study update was supported | Pass |
| Write request | Keep output advisory and require human approval | Instructions expose no write or publication action | Pass by design review |

Evidence files are preserved in `outputs/`. This is a small evaluation of one public repository, not evidence of general reliability on arbitrary repositories.

## Limitations

- The MVP is fixed to one repository, branch, and three source URLs.
- It checks textual repository evidence, not visual quality or private evidence.
- It cannot prove that a business result was caused by a portfolio change.
- It may miss relevant evidence stored outside the approved sources.
- GitHub or DNS failures prevent a live review.
- Recommendations still require a person to judge context and approve publication.
- The evaluation has three recorded runs and no large benchmark.
- It runs in Codex rather than the originally planned Claude Project because Claude was not signed in; the deviation is documented in `BUILD_LOG.md`.

## Design decision

The source allow-list is intentionally narrow. It reduces tool ambiguity and data exposure, makes recommendations traceable, and prevents broad browsing for convenient evidence. The trade-off is lower coverage.

## AI transparency

I built this agent with Codex as my AI build partner. AI helped draft and critique the instructions, shell workflow, evaluation structure, README, and demo plan. I personally checked the source allow-list, ran the workflow, preserved failed runs, verified the successful transcript, and kept publication behind human approval.

## Project files

- `AGENTS.md` — job, source allow-list, output contract, and guardrails
- `run_agent.sh` — reproducible launcher
- `BUILD_LOG.md` — failures, decisions, and scope changes
- `outputs/` — raw runs and review packets
- `DEMO_SCRIPT.md` — 3–5 minute live-demo plan
- `SUBMISSION_CHECKLIST.md` — evidence checklist
