```bash
grep -n 'LEGACY_DRIFT_SR188' /opt/sre/runbooks/adm.md
sed -i 's|LEGACY_DRIFT_SR188|Runbook: adm|g' /opt/sre/runbooks/adm.md
cat /opt/sre/runbooks/adm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/adm.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
