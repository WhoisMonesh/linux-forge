```bash
grep -n 'LEGACY_DRIFT_CL284' /opt/cloud/cloud-init/lens.yaml
sed -i 's|LEGACY_DRIFT_CL284|hostname: lens-node|g' /opt/cloud/cloud-init/lens.yaml
cat /opt/cloud/cloud-init/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/lens.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
