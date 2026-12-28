```bash
grep -n 'legacy-se018.invalid' /opt/mesh/istio/vs-cdn.yaml
sed -i 's|legacy-se018.invalid|cdn.svc.cluster.local|g' /opt/mesh/istio/vs-cdn.yaml
cat /opt/mesh/istio/vs-cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cdn.yaml` contained a drifted/misconfigured value (`legacy-se018.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
