```bash
grep -n 'legacy-se027.invalid' /opt/mesh/istio/vs-data.yaml
sed -i 's|legacy-se027.invalid|data.svc.cluster.local|g' /opt/mesh/istio/vs-data.yaml
cat /opt/mesh/istio/vs-data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-data.yaml` contained a drifted/misconfigured value (`legacy-se027.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
