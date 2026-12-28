```bash
grep -n 'LEGACY_DRIFT_CL273' /opt/cloud/cloud-init/harbor.yaml
sed -i 's|LEGACY_DRIFT_CL273|hostname: harbor-node|g' /opt/cloud/cloud-init/harbor.yaml
cat /opt/cloud/cloud-init/harbor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/harbor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
