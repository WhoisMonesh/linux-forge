```bash
grep -n 'LEGACY_DRIFT_SR224' /opt/sre/runbooks/flag.md
sed -i 's|LEGACY_DRIFT_SR224|Runbook: flag|g' /opt/sre/runbooks/flag.md
cat /opt/sre/runbooks/flag.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/flag.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
