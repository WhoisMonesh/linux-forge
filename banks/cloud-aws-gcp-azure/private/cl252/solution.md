```bash
grep -n 'LEGACY_DRIFT_CL252' /opt/cloud/cloud-init/bridge.yaml
sed -i 's|LEGACY_DRIFT_CL252|hostname: bridge-node|g' /opt/cloud/cloud-init/bridge.yaml
cat /opt/cloud/cloud-init/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/bridge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
