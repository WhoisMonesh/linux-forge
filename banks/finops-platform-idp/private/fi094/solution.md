```bash
grep -n 'LEGACY_DRIFT_FI094' /opt/idp/crossplane/etl.yaml
sed -i 's|LEGACY_DRIFT_FI094|name: etl-db|g' /opt/idp/crossplane/etl.yaml
cat /opt/idp/crossplane/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
