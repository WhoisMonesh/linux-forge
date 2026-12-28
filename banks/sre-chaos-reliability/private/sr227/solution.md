```bash
grep -n 'LEGACY_DRIFT_SR227' /opt/sre/runbooks/fw.md
sed -i 's|LEGACY_DRIFT_SR227|Runbook: fw|g' /opt/sre/runbooks/fw.md
cat /opt/sre/runbooks/fw.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/fw.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
