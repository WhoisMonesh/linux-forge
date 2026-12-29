```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/lens.yaml
sed -i 's|temp-lifecycle-rule|hostname: lens-node|g' /opt/cloud/cloud-init/lens.yaml
cat /opt/cloud/cloud-init/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/lens.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
