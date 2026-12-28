```bash
grep -n 'LEGACY_DRIFT_SR210' /opt/sre/runbooks/core.md
sed -i 's|LEGACY_DRIFT_SR210|Runbook: core|g' /opt/sre/runbooks/core.md
cat /opt/sre/runbooks/core.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/core.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
