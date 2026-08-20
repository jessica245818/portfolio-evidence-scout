# Record the required raw run on your Mac

The MVP is working. This is the one remaining manual step because macOS blocked automated screen recording.

1. Open **Terminal**.
2. Press **Shift–Command–5**.
3. Choose **Record Entire Screen**, then click **Record**.
4. In Terminal, paste this one command and press Return:

```sh
cd "/Users/jessicageorge/Documents/New project 4/portfolio-evidence-scout" && ./run_agent.sh
```

5. Do not type or edit anything while it runs. Let the request, three live `curl` tool calls, and final review packet appear.
6. When the final `Report saved` line is visible, leave it on screen for five seconds, then click the stop icon in the macOS menu bar.
7. Rename the recording `portfolio_evidence_scout_raw_run.mov` and post it with this package.

Expected run time is roughly 30–60 seconds. That is acceptable: the assignment says “about 2 minutes,” and the important requirement is the unedited full loop.

If macOS asks for access, open **System Settings → Privacy & Security → Screen & System Audio Recording**, enable Terminal, reopen Terminal, and repeat.

