```bash
grep -n 'LEGACY_DRIFT_FI122' /opt/idp/crossplane/map.yaml
sed -i 's|LEGACY_DRIFT_FI122|name: map-db|g' /opt/idp/crossplane/map.yaml
cat /opt/idp/crossplane/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
