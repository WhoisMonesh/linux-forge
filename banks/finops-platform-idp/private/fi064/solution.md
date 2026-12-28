```bash
grep -n 'LEGACY_DRIFT_FI064' /opt/idp/crossplane/adm.yaml
sed -i 's|LEGACY_DRIFT_FI064|name: adm-db|g' /opt/idp/crossplane/adm.yaml
cat /opt/idp/crossplane/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
