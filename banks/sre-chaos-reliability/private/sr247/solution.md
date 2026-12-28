```bash
grep -n 'LEGACY_DRIFT_SR247' /opt/sre/runbooks/mesh.md
sed -i 's|LEGACY_DRIFT_SR247|Runbook: mesh|g' /opt/sre/runbooks/mesh.md
cat /opt/sre/runbooks/mesh.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/mesh.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
