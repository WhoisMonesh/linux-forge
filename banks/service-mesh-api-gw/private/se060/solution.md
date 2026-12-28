```bash
grep -n 'legacy-se060.invalid' /opt/mesh/istio/vs-map.yaml
sed -i 's|legacy-se060.invalid|map.svc.cluster.local|g' /opt/mesh/istio/vs-map.yaml
cat /opt/mesh/istio/vs-map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-map.yaml` contained a drifted/misconfigured value (`legacy-se060.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
