```bash
grep -n 'LEGACY_DRIFT_CL246' /opt/cloud/cloud-init/zeta.yaml
sed -i 's|LEGACY_DRIFT_CL246|hostname: zeta-node|g' /opt/cloud/cloud-init/zeta.yaml
cat /opt/cloud/cloud-init/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/zeta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
