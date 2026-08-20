# Portfolio Evidence Scout — 3–5 minute live demo

Record the real Terminal and generated output in one unedited take. Do not use slides.

## Before recording

Open Terminal at a readable size. Start recording with **Shift–Command–5**. Do not show passwords, tokens, private tabs, notifications, or client data.

## 0:00–0:35 — Job and user

> This is Portfolio Evidence Scout, a read-only personal agent I built for reviewing my public portfolio. It compares portfolio claims with repository evidence and returns a source-linked review packet. It never publishes on my behalf.

## 0:35–1:05 — Design decision

Open `AGENTS.md` and show the three allowed URLs.

> My main design decision was to allow exactly three public sources: the README, page HTML, and latest commit metadata. This makes recommendations traceable and limits data exposure. The trade-off is that it can miss evidence stored elsewhere.

## 1:05–2:30 — Live run

```sh
cd portfolio-evidence-scout && ./run_agent.sh
```

> The launcher gives the agent one request. It retrieves current public evidence, compares claims, and writes a raw transcript and final packet. I do not edit anything during the run.

Let it finish and show both saved-file lines.

## 2:30–3:35 — Result

Open the newest `outputs/review_packet_*.md`.

> The packet names sources, separates evidence from interpretation, ranks any update, states uncertainty, and ends with a human checklist. “No supported update” is valid when evidence is insufficient.

Show one source URL and one human-review item.

## 3:35–4:15 — Limitation and AI transparency

> One limitation is that this MVP checks only three files in one public repository. It does not inspect private evidence, visual quality, or prove business impact. A person must approve every public change.

> I built this with Codex. AI helped draft and critique the instructions and workflow. I checked the source boundary, ran the evaluations, preserved failures, verified the successful output, and kept publication human-controlled.

## 4:15–4:35 — Close

> The value is not automatic copywriting. It is a repeatable evidence check that makes unsupported claims harder to publish.

Upload the unedited video and paste its public link into `DEMO_VIDEO_URL.txt`.
