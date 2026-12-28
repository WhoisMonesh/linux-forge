```bash
grep -n 'LEGACY_DRIFT_SE087' /opt/mesh/mtls/pa-crm.yaml
sed -i 's|LEGACY_DRIFT_SE087|name: crm-strict|g' /opt/mesh/mtls/pa-crm.yaml
cat /opt/mesh/mtls/pa-crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
