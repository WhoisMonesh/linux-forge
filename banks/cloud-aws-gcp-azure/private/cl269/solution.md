```bash
grep -n 'LEGACY_DRIFT_CL269' /opt/cloud/cloud-init/frost.yaml
sed -i 's|LEGACY_DRIFT_CL269|hostname: frost-node|g' /opt/cloud/cloud-init/frost.yaml
cat /opt/cloud/cloud-init/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/frost.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
