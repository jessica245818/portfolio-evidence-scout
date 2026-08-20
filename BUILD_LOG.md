# Portfolio Evidence Scout — MVP build log

## 20 August 2026 — Scope frozen

I kept the FL-06 job narrow: inspect one public portfolio repository and return an evidence-backed review packet. I cut scheduled runs, private repositories, write tools, multi-agent orchestration, automatic screenshots, commits, and deployment. These features were not needed to prove the core loop and would increase risk.

## 20 August 2026 — First platform attempt blocked

I tried to open Claude to build the planned Claude Project, but the controllable browser reached the Claude sign-in page and no signed-in Chrome session was available. I did not enter credentials or pretend the Project existed.

Change: I used the fallback allowed by the FL-06 spec—Codex as the agent host—with a live read-only GitHub connection. The same job, instructions, output schema, stop rules, and human approval boundary remain unchanged. Migration back to Claude only requires copying `AGENTS.md` into Project instructions and connecting the same public repository.

## 20 August 2026 — Tool boundary tightened

The first manual connector test returned much more commit JSON than the decision needed, including account metadata. Nothing private was exposed, but the result was noisy.

Change: the MVP instructions now ask for only `README.md`, `index.html`, and the latest commit facts, and require the final packet to cite exact public URLs rather than repeat raw payloads.

## 20 August 2026 — False-positive risk found

The portfolio is intentionally an “empty but live” page. A loose instruction such as “improve my portfolio” would encourage generic invented case-study copy.

Change: the agent must say `No supported update` when the repository does not prove a stronger claim. It may recommend gathering evidence, but it cannot turn missing proof into a result.

## 20 August 2026 — MVP run

Attempt 1 was a real failure. The CLI chose web search instead of a direct GitHub endpoint, hit a retrieval/cache barrier, retried once, and then correctly stopped under the stop rule. It returned `No supported update`, but this did not satisfy the connected-tool MVP because no repository content was retrieved. I kept the failed transcript instead of deleting it.

Change: I replaced the vague phrase “live read-only retrieval” with three exact public GitHub raw/API URLs and explicitly permitted only read-only `curl -fsSL` calls through the shell tool. This removed tool-choice ambiguity while preserving the same safety boundary.

Attempt 2 still failed. The instruction was now correct, and the agent selected the shell tool and exact URLs, but the CLI's read-only sandbox disabled DNS. It retried once and stopped safely. This proved that “read-only” at the instruction level and “read-only sandbox” at the process level are different controls.

Change: I enabled the network-capable execution sandbox while leaving the agent's instruction boundary unchanged: only three read-only `curl -fsSL` calls are permitted, and all writes or external communication remain forbidden. This was the smallest change that could make the live connection work.

Attempt 3 completed the full loop from one request. It retrieved current public GitHub evidence, compared the README and page copy, and returned a structured review packet without editing the repository. All raw transcripts and final Markdown packets are stored under `outputs/`.

## What still needs human review

- Decide whether the current one-line claim accurately represents Jessica's work.
- Supply real case-study evidence before replacing “Portfolio in progress.”
- Approve every future repository write or publication.
- Re-run the same request in Claude after Jessica signs in and connects GitHub if the assignment reviewer requires the originally selected host.

## 20 August 2026 — Capture attempt blocked by macOS

I attempted to start an unedited 110-second screen recording while rerunning the agent in Terminal. macOS returned `capture error: The operation could not be completed`, which indicates that the controlling app does not have Screen Recording permission. I did not substitute a constructed or edited video and call it raw evidence.

The successful raw text transcript is preserved as `outputs/raw_run_20260820_180448.txt`. Jessica must make the visual capture once from her Mac using the steps in `RECORD_RAW_RUN.md`; the command itself is already tested and needs no mid-run editing.
