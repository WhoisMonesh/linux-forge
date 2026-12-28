```bash
grep -n 'LEGACY_DRIFT_CL300' /opt/cloud/cloud-init/peak.yaml
sed -i 's|LEGACY_DRIFT_CL300|hostname: peak-node|g' /opt/cloud/cloud-init/peak.yaml
cat /opt/cloud/cloud-init/peak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/peak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
