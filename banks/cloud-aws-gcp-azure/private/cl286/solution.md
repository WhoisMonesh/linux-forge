```bash
grep -n 'LEGACY_DRIFT_CL286' /opt/cloud/cloud-init/matrix.yaml
sed -i 's|LEGACY_DRIFT_CL286|hostname: matrix-node|g' /opt/cloud/cloud-init/matrix.yaml
cat /opt/cloud/cloud-init/matrix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/matrix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
