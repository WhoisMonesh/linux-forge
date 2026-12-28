```bash
grep -n 'LEGACY_DRIFT_SR246' /opt/sre/runbooks/map.md
sed -i 's|LEGACY_DRIFT_SR246|Runbook: map|g' /opt/sre/runbooks/map.md
cat /opt/sre/runbooks/map.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/map.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
