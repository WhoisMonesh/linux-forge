```bash
grep -n 'legacy-se014.invalid' /opt/mesh/istio/vs-bus.yaml
sed -i 's|legacy-se014.invalid|bus.svc.cluster.local|g' /opt/mesh/istio/vs-bus.yaml
cat /opt/mesh/istio/vs-bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-bus.yaml` contained a drifted/misconfigured value (`legacy-se014.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
