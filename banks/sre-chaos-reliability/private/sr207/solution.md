```bash
grep -n 'LEGACY_DRIFT_SR207' /opt/sre/runbooks/ci.md
sed -i 's|LEGACY_DRIFT_SR207|Runbook: ci|g' /opt/sre/runbooks/ci.md
cat /opt/sre/runbooks/ci.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/ci.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
