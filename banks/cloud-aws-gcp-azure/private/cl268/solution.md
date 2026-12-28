```bash
grep -n 'LEGACY_DRIFT_CL268' /opt/cloud/cloud-init/forge.yaml
sed -i 's|LEGACY_DRIFT_CL268|hostname: forge-node|g' /opt/cloud/cloud-init/forge.yaml
cat /opt/cloud/cloud-init/forge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/forge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
