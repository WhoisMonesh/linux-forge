```bash
grep -n 'legacy-se039.invalid' /opt/mesh/istio/vs-flow.yaml
sed -i 's|legacy-se039.invalid|flow.svc.cluster.local|g' /opt/mesh/istio/vs-flow.yaml
cat /opt/mesh/istio/vs-flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-flow.yaml` contained a drifted/misconfigured value (`legacy-se039.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
