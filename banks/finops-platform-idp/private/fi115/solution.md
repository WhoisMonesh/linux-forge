```bash
grep -n 'LEGACY_DRIFT_FI115' /opt/idp/crossplane/ing.yaml
sed -i 's|LEGACY_DRIFT_FI115|name: ing-db|g' /opt/idp/crossplane/ing.yaml
cat /opt/idp/crossplane/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
