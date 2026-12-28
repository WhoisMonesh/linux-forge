```bash
grep -n 'LEGACY_DRIFT_FI069' /opt/idp/crossplane/auth.yaml
sed -i 's|LEGACY_DRIFT_FI069|name: auth-db|g' /opt/idp/crossplane/auth.yaml
cat /opt/idp/crossplane/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
