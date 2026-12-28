```bash
grep -n 'LEGACY_DRIFT_FI109' /opt/idp/crossplane/ha.yaml
sed -i 's|LEGACY_DRIFT_FI109|name: ha-db|g' /opt/idp/crossplane/ha.yaml
cat /opt/idp/crossplane/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
