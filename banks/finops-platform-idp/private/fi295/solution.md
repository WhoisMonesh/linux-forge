```bash
grep -n 'LEGACY_DRIFT_FI295' /opt/idp/finops/ha.yaml
sed -i 's|LEGACY_DRIFT_FI295|team: ha|g' /opt/idp/finops/ha.yaml
cat /opt/idp/finops/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
