```bash
grep -n 'LEGACY_DRIFT_FI308' /opt/idp/finops/map.yaml
sed -i 's|LEGACY_DRIFT_FI308|team: map|g' /opt/idp/finops/map.yaml
cat /opt/idp/finops/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
