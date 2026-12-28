```bash
grep -n 'LEGACY_DRIFT_CL251' /opt/cloud/cloud-init/beacon.yaml
sed -i 's|LEGACY_DRIFT_CL251|hostname: beacon-node|g' /opt/cloud/cloud-init/beacon.yaml
cat /opt/cloud/cloud-init/beacon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/beacon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
