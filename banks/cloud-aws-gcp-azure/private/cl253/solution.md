```bash
grep -n 'LEGACY_DRIFT_CL253' /opt/cloud/cloud-init/carbon.yaml
sed -i 's|LEGACY_DRIFT_CL253|hostname: carbon-node|g' /opt/cloud/cloud-init/carbon.yaml
cat /opt/cloud/cloud-init/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/carbon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
