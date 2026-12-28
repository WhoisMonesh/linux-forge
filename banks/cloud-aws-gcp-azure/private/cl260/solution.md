```bash
grep -n 'LEGACY_DRIFT_CL260' /opt/cloud/cloud-init/crown.yaml
sed -i 's|LEGACY_DRIFT_CL260|hostname: crown-node|g' /opt/cloud/cloud-init/crown.yaml
cat /opt/cloud/cloud-init/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/crown.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
