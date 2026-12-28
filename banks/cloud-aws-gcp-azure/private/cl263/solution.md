```bash
grep -n 'LEGACY_DRIFT_CL263' /opt/cloud/cloud-init/edge.yaml
sed -i 's|LEGACY_DRIFT_CL263|hostname: edge-node|g' /opt/cloud/cloud-init/edge.yaml
cat /opt/cloud/cloud-init/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
