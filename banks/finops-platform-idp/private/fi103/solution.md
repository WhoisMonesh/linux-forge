```bash
grep -n 'LEGACY_DRIFT_FI103' /opt/idp/crossplane/fw.yaml
sed -i 's|LEGACY_DRIFT_FI103|name: fw-db|g' /opt/idp/crossplane/fw.yaml
cat /opt/idp/crossplane/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
