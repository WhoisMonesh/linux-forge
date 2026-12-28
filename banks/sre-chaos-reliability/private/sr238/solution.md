```bash
grep -n 'LEGACY_DRIFT_SR238' /opt/sre/runbooks/img.md
sed -i 's|LEGACY_DRIFT_SR238|Runbook: img|g' /opt/sre/runbooks/img.md
cat /opt/sre/runbooks/img.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/img.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
