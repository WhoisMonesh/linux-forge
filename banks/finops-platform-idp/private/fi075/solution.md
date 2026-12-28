```bash
grep -n 'LEGACY_DRIFT_FI075' /opt/idp/crossplane/boot.yaml
sed -i 's|LEGACY_DRIFT_FI075|name: boot-db|g' /opt/idp/crossplane/boot.yaml
cat /opt/idp/crossplane/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
