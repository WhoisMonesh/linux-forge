```bash
grep -n 'LEGACY_DRIFT_CL248' /opt/cloud/cloud-init/omega.yaml
sed -i 's|LEGACY_DRIFT_CL248|hostname: omega-node|g' /opt/cloud/cloud-init/omega.yaml
cat /opt/cloud/cloud-init/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/omega.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
