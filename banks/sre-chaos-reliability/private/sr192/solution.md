```bash
grep -n 'LEGACY_DRIFT_SR192' /opt/sre/runbooks/arch.md
sed -i 's|LEGACY_DRIFT_SR192|Runbook: arch|g' /opt/sre/runbooks/arch.md
cat /opt/sre/runbooks/arch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/arch.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
