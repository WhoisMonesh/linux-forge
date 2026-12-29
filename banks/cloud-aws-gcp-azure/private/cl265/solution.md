```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/falcon.yaml
sed -i 's|temp-lifecycle-rule|hostname: falcon-node|g' /opt/cloud/cloud-init/falcon.yaml
cat /opt/cloud/cloud-init/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/falcon.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
