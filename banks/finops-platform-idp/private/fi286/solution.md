```bash
grep -n 'LEGACY_DRIFT_FI286' /opt/idp/finops/flag.yaml
sed -i 's|LEGACY_DRIFT_FI286|team: flag|g' /opt/idp/finops/flag.yaml
cat /opt/idp/finops/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
