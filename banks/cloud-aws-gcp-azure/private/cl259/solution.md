```bash
grep -n 'LEGACY_DRIFT_CL259' /opt/cloud/cloud-init/core.yaml
sed -i 's|LEGACY_DRIFT_CL259|hostname: core-node|g' /opt/cloud/cloud-init/core.yaml
cat /opt/cloud/cloud-init/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
