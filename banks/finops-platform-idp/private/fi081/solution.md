```bash
grep -n 'LEGACY_DRIFT_FI081' /opt/idp/crossplane/cert.yaml
sed -i 's|LEGACY_DRIFT_FI081|name: cert-db|g' /opt/idp/crossplane/cert.yaml
cat /opt/idp/crossplane/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
