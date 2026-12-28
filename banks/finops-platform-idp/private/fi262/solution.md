```bash
grep -n 'LEGACY_DRIFT_FI262' /opt/idp/finops/bus.yaml
sed -i 's|LEGACY_DRIFT_FI262|team: bus|g' /opt/idp/finops/bus.yaml
cat /opt/idp/finops/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
