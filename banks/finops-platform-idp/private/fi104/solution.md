```bash
grep -n 'LEGACY_DRIFT_FI104' /opt/idp/crossplane/geo.yaml
sed -i 's|LEGACY_DRIFT_FI104|name: geo-db|g' /opt/idp/crossplane/geo.yaml
cat /opt/idp/crossplane/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
