```bash
grep -n 'LEGACY_DRIFT_CL278' /opt/cloud/cloud-init/jet.yaml
sed -i 's|LEGACY_DRIFT_CL278|hostname: jet-node|g' /opt/cloud/cloud-init/jet.yaml
cat /opt/cloud/cloud-init/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/jet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
