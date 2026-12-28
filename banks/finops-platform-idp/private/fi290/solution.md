```bash
grep -n 'LEGACY_DRIFT_FI290' /opt/idp/finops/geo.yaml
sed -i 's|LEGACY_DRIFT_FI290|team: geo|g' /opt/idp/finops/geo.yaml
cat /opt/idp/finops/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
