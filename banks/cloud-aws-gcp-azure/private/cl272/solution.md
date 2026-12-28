```bash
grep -n 'LEGACY_DRIFT_CL272' /opt/cloud/cloud-init/granite.yaml
sed -i 's|LEGACY_DRIFT_CL272|hostname: granite-node|g' /opt/cloud/cloud-init/granite.yaml
cat /opt/cloud/cloud-init/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/granite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
