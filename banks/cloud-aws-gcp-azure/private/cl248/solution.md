```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/omega.yaml
sed -i 's|temp-lifecycle-rule|hostname: omega-node|g' /opt/cloud/cloud-init/omega.yaml
cat /opt/cloud/cloud-init/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/omega.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
