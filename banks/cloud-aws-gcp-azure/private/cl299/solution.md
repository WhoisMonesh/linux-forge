```bash
grep -n 'LEGACY_DRIFT_CL299' /opt/cloud/cloud-init/oxide.yaml
sed -i 's|LEGACY_DRIFT_CL299|hostname: oxide-node|g' /opt/cloud/cloud-init/oxide.yaml
cat /opt/cloud/cloud-init/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/oxide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
