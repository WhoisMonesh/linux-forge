```bash
grep -n 'LEGACY_DRIFT_SR213' /opt/sre/runbooks/data.md
sed -i 's|LEGACY_DRIFT_SR213|Runbook: data|g' /opt/sre/runbooks/data.md
cat /opt/sre/runbooks/data.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/data.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
