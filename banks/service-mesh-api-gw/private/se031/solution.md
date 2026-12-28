```bash
grep -n 'legacy-se031.invalid' /opt/mesh/istio/vs-edge.yaml
sed -i 's|legacy-se031.invalid|edge.svc.cluster.local|g' /opt/mesh/istio/vs-edge.yaml
cat /opt/mesh/istio/vs-edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-edge.yaml` contained a drifted/misconfigured value (`legacy-se031.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
