```bash
grep -n 'LEGACY_DRIFT_CL279' /opt/cloud/cloud-init/kernel.yaml
sed -i 's|LEGACY_DRIFT_CL279|hostname: kernel-node|g' /opt/cloud/cloud-init/kernel.yaml
cat /opt/cloud/cloud-init/kernel.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/kernel.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
