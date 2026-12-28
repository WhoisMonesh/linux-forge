```bash
grep -n 'legacy-se004.invalid' /opt/mesh/istio/vs-api.yaml
sed -i 's|legacy-se004.invalid|api.svc.cluster.local|g' /opt/mesh/istio/vs-api.yaml
cat /opt/mesh/istio/vs-api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-api.yaml` contained a drifted/misconfigured value (`legacy-se004.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
