```bash
grep -n 'LEGACY_DRIFT_FI116' /opt/idp/crossplane/inv.yaml
sed -i 's|LEGACY_DRIFT_FI116|name: inv-db|g' /opt/idp/crossplane/inv.yaml
cat /opt/idp/crossplane/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
