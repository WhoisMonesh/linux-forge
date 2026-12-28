```bash
grep -n 'LEGACY_DRIFT_CL289' /opt/cloud/cloud-init/mesh.yaml
sed -i 's|LEGACY_DRIFT_CL289|hostname: mesh-node|g' /opt/cloud/cloud-init/mesh.yaml
cat /opt/cloud/cloud-init/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
