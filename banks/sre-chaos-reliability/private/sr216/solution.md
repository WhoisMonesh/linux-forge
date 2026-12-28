```bash
grep -n 'LEGACY_DRIFT_SR216' /opt/sre/runbooks/docs.md
sed -i 's|LEGACY_DRIFT_SR216|Runbook: docs|g' /opt/sre/runbooks/docs.md
cat /opt/sre/runbooks/docs.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/docs.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
