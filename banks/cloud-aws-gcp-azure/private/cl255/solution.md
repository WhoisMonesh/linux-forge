```bash
grep -n 'LEGACY_DRIFT_CL255' /opt/cloud/cloud-init/cipher.yaml
sed -i 's|LEGACY_DRIFT_CL255|hostname: cipher-node|g' /opt/cloud/cloud-init/cipher.yaml
cat /opt/cloud/cloud-init/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/cipher.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
