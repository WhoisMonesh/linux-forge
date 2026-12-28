```bash
grep -n 'LEGACY_DRIFT_SR223' /opt/sre/runbooks/fin.md
sed -i 's|LEGACY_DRIFT_SR223|Runbook: fin|g' /opt/sre/runbooks/fin.md
cat /opt/sre/runbooks/fin.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/fin.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
