```bash
grep -n 'LEGACY_DRIFT_CL276' /opt/cloud/cloud-init/iron.yaml
sed -i 's|LEGACY_DRIFT_CL276|hostname: iron-node|g' /opt/cloud/cloud-init/iron.yaml
cat /opt/cloud/cloud-init/iron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/iron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
