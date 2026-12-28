```bash
grep -n 'LEGACY_DRIFT_CL287' /opt/cloud/cloud-init/meadow.yaml
sed -i 's|LEGACY_DRIFT_CL287|hostname: meadow-node|g' /opt/cloud/cloud-init/meadow.yaml
cat /opt/cloud/cloud-init/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/meadow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
