```bash
grep -n 'legacy-se042.invalid' /opt/mesh/istio/vs-geo.yaml
sed -i 's|legacy-se042.invalid|geo.svc.cluster.local|g' /opt/mesh/istio/vs-geo.yaml
cat /opt/mesh/istio/vs-geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-geo.yaml` contained a drifted/misconfigured value (`legacy-se042.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
