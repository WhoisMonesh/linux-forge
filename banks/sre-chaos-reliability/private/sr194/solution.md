```bash
grep -n 'LEGACY_DRIFT_SR194' /opt/sre/runbooks/auto.md
sed -i 's|LEGACY_DRIFT_SR194|Runbook: auto|g' /opt/sre/runbooks/auto.md
cat /opt/sre/runbooks/auto.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/auto.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
