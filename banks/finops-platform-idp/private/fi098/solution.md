```bash
grep -n 'LEGACY_DRIFT_FI098' /opt/idp/crossplane/file.yaml
sed -i 's|LEGACY_DRIFT_FI098|name: file-db|g' /opt/idp/crossplane/file.yaml
cat /opt/idp/crossplane/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
