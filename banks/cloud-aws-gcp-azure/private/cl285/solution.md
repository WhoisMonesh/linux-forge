```bash
grep -n 'LEGACY_DRIFT_CL285' /opt/cloud/cloud-init/lunar.yaml
sed -i 's|LEGACY_DRIFT_CL285|hostname: lunar-node|g' /opt/cloud/cloud-init/lunar.yaml
cat /opt/cloud/cloud-init/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/lunar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
