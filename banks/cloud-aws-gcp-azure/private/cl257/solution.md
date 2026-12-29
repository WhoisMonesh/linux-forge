```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/cloud-init/cobalt.yaml
sed -i 's|temp-lifecycle-rule|hostname: cobalt-node|g' /opt/cloud/cloud-init/cobalt.yaml
cat /opt/cloud/cloud-init/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/cobalt.yaml` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
