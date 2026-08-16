---
description: Personalize this CP-prep template with your name and reset progress to a clean slate.
---

The user is initializing this competitive-programming prep template for themselves. `$ARGUMENTS` may contain their name.

Do the following:

1. **Get the name.** If `$ARGUMENTS` is non-empty, use it as the user's name. Otherwise ask "What's your name?" and wait for the answer.

2. **Compute dates.** Let `START_DATE` = today (format YYYY-MM-DD). The track is 16 weeks / 112 days, split into four 28-day phases:
   - Phase 1: `START_DATE` → `START_DATE + 27 days`
   - Phase 2: `START_DATE + 28 days` → `START_DATE + 55 days`
   - Phase 3: `START_DATE + 56 days` → `START_DATE + 83 days`
   - Phase 4: `START_DATE + 84 days` → `START_DATE + 111 days` (= `END_DATE`)

3. **Edit `CLAUDE.md`** in the repo root: replace `{{USER_NAME}}`, `{{START_DATE}}`, `{{END_DATE}}`, `{{PHASE1_START}}`, `{{PHASE1_END}}`, `{{PHASE2_START}}`, `{{PHASE2_END}}`, `{{PHASE3_START}}`, `{{PHASE3_END}}`, `{{PHASE4_START}}`, `{{PHASE4_END}}` with the computed values. There should be no `{{...}}` placeholders left afterward.

4. **Edit `config.json`**: set `userName` to the name from step 1 and `startDate` to `START_DATE`. Leave `codingRepoPath` untouched unless the user asks to change it — mention in your final summary that they can edit that field directly to point at their own coding-practice repo.

5. **Reset progress**: overwrite `cp-progress.json` with exactly:
   ```json
   {"version":1,"items":{},"ratings":{},"lastModified":null}
   ```

6. **Tell the user**, briefly:
   - Their name and dates are set, and progress has been reset.
   - The dashboard (`cp_dashboard.html`) also caches state in browser `localStorage` (key `cpSchedule.state.v1`), which this command cannot reach. If they want a fully clean dashboard view, open it in a private/incognito window or clear site data for `localhost:8787` once.
