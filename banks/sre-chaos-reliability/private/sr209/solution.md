```bash
grep -n 'LEGACY_DRIFT_SR209' /opt/sre/runbooks/cms.md
sed -i 's|LEGACY_DRIFT_SR209|Runbook: cms|g' /opt/sre/runbooks/cms.md
cat /opt/sre/runbooks/cms.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cms.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
