```bash
grep -n 'LEGACY_DRIFT_CL288' /opt/cloud/cloud-init/mercury.yaml
sed -i 's|LEGACY_DRIFT_CL288|hostname: mercury-node|g' /opt/cloud/cloud-init/mercury.yaml
cat /opt/cloud/cloud-init/mercury.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/mercury.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
