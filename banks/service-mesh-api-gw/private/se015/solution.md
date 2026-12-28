```bash
grep -n 'legacy-se015.invalid' /opt/mesh/istio/vs-cache.yaml
sed -i 's|legacy-se015.invalid|cache.svc.cluster.local|g' /opt/mesh/istio/vs-cache.yaml
cat /opt/mesh/istio/vs-cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cache.yaml` contained a drifted/misconfigured value (`legacy-se015.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
