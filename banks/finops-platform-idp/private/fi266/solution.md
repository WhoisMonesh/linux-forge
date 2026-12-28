```bash
grep -n 'LEGACY_DRIFT_FI266' /opt/idp/finops/cdn.yaml
sed -i 's|LEGACY_DRIFT_FI266|team: cdn|g' /opt/idp/finops/cdn.yaml
cat /opt/idp/finops/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
