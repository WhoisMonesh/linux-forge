# [On-Call Handoff] Prometheus Alert Rule: PodCrashLooping

Previous on-call escalated **Prometheus Alert Rule: PodCrashLooping** (`O020`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/prometheus/alerts/PodCrashLooping.yml`
- **Goal:** Ensure **`alert: PodCrashLooping`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/prometheus/alerts/PodCrashLooping.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
