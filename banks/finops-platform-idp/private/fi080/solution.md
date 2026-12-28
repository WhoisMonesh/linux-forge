```bash
grep -n 'LEGACY_DRIFT_FI080' /opt/idp/crossplane/cdn.yaml
sed -i 's|LEGACY_DRIFT_FI080|name: cdn-db|g' /opt/idp/crossplane/cdn.yaml
cat /opt/idp/crossplane/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
