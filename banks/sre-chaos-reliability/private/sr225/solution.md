```bash
grep -n 'LEGACY_DRIFT_SR225' /opt/sre/runbooks/flow.md
sed -i 's|LEGACY_DRIFT_SR225|Runbook: flow|g' /opt/sre/runbooks/flow.md
cat /opt/sre/runbooks/flow.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/flow.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
