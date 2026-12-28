```bash
grep -n 'LEGACY_DRIFT_FI099' /opt/idp/crossplane/fin.yaml
sed -i 's|LEGACY_DRIFT_FI099|name: fin-db|g' /opt/idp/crossplane/fin.yaml
cat /opt/idp/crossplane/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
