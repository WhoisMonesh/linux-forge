```bash
grep -n 'LEGACY_DRIFT_SE121' /opt/mesh/mtls/pa-mail.yaml
sed -i 's|LEGACY_DRIFT_SE121|name: mail-strict|g' /opt/mesh/mtls/pa-mail.yaml
cat /opt/mesh/mtls/pa-mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
