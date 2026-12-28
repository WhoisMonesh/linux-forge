```bash
grep -n 'LEGACY_DRIFT_FI263' /opt/idp/finops/cache.yaml
sed -i 's|LEGACY_DRIFT_FI263|team: cache|g' /opt/idp/finops/cache.yaml
cat /opt/idp/finops/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
