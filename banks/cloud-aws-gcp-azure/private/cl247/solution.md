```bash
grep -n 'LEGACY_DRIFT_CL247' /opt/cloud/cloud-init/theta.yaml
sed -i 's|LEGACY_DRIFT_CL247|hostname: theta-node|g' /opt/cloud/cloud-init/theta.yaml
cat /opt/cloud/cloud-init/theta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/theta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
