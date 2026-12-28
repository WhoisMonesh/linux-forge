```bash
grep -n 'LEGACY_DRIFT_FI102' /opt/idp/crossplane/form.yaml
sed -i 's|LEGACY_DRIFT_FI102|name: form-db|g' /opt/idp/crossplane/form.yaml
cat /opt/idp/crossplane/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
