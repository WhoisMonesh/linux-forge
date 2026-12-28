```bash
grep -n 'LEGACY_DRIFT_FI071' /opt/idp/crossplane/bak.yaml
sed -i 's|LEGACY_DRIFT_FI071|name: bak-db|g' /opt/idp/crossplane/bak.yaml
cat /opt/idp/crossplane/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
