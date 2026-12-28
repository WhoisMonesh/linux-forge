```bash
grep -n 'LEGACY_DRIFT_SR242' /opt/sre/runbooks/key.md
sed -i 's|LEGACY_DRIFT_SR242|Runbook: key|g' /opt/sre/runbooks/key.md
cat /opt/sre/runbooks/key.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/key.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
