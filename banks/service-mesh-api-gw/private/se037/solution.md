```bash
grep -n 'legacy-se037.invalid' /opt/mesh/istio/vs-fin.yaml
sed -i 's|legacy-se037.invalid|fin.svc.cluster.local|g' /opt/mesh/istio/vs-fin.yaml
cat /opt/mesh/istio/vs-fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-fin.yaml` contained a drifted/misconfigured value (`legacy-se037.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
