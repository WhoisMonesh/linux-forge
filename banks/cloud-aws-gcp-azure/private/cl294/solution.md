```bash
grep -n 'LEGACY_DRIFT_CL294' /opt/cloud/cloud-init/nova.yaml
sed -i 's|LEGACY_DRIFT_CL294|hostname: nova-node|g' /opt/cloud/cloud-init/nova.yaml
cat /opt/cloud/cloud-init/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/nova.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
