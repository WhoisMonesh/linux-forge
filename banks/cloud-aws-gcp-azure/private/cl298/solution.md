```bash
grep -n 'LEGACY_DRIFT_CL298' /opt/cloud/cloud-init/origin.yaml
sed -i 's|LEGACY_DRIFT_CL298|hostname: origin-node|g' /opt/cloud/cloud-init/origin.yaml
cat /opt/cloud/cloud-init/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/origin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
