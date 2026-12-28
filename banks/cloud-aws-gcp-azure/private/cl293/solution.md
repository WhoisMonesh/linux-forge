```bash
grep -n 'LEGACY_DRIFT_CL293' /opt/cloud/cloud-init/node.yaml
sed -i 's|LEGACY_DRIFT_CL293|hostname: node-node|g' /opt/cloud/cloud-init/node.yaml
cat /opt/cloud/cloud-init/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/node.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
