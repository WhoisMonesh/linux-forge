```bash
grep -n 'LEGACY_DRIFT_SR217' /opt/sre/runbooks/edge.md
sed -i 's|LEGACY_DRIFT_SR217|Runbook: edge|g' /opt/sre/runbooks/edge.md
cat /opt/sre/runbooks/edge.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/edge.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
