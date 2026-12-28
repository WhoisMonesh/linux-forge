```bash
grep -n 'legacy-se025.invalid' /opt/mesh/istio/vs-crm.yaml
sed -i 's|legacy-se025.invalid|crm.svc.cluster.local|g' /opt/mesh/istio/vs-crm.yaml
cat /opt/mesh/istio/vs-crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-crm.yaml` contained a drifted/misconfigured value (`legacy-se025.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
