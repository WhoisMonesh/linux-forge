```bash
grep -n 'LEGACY_DRIFT_CL297' /opt/cloud/cloud-init/orbit.yaml
sed -i 's|LEGACY_DRIFT_CL297|hostname: orbit-node|g' /opt/cloud/cloud-init/orbit.yaml
cat /opt/cloud/cloud-init/orbit.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/orbit.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
