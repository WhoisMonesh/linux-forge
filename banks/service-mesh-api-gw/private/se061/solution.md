```bash
grep -n 'legacy-se061.invalid' /opt/mesh/istio/vs-mesh.yaml
sed -i 's|legacy-se061.invalid|mesh.svc.cluster.local|g' /opt/mesh/istio/vs-mesh.yaml
cat /opt/mesh/istio/vs-mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-mesh.yaml` contained a drifted/misconfigured value (`legacy-se061.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
