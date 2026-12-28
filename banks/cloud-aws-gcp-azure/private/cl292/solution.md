```bash
grep -n 'LEGACY_DRIFT_CL292' /opt/cloud/cloud-init/nimbus.yaml
sed -i 's|LEGACY_DRIFT_CL292|hostname: nimbus-node|g' /opt/cloud/cloud-init/nimbus.yaml
cat /opt/cloud/cloud-init/nimbus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/nimbus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
