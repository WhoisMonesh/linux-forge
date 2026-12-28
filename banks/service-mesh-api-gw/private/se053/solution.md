```bash
grep -n 'legacy-se053.invalid' /opt/mesh/istio/vs-ing.yaml
sed -i 's|legacy-se053.invalid|ing.svc.cluster.local|g' /opt/mesh/istio/vs-ing.yaml
cat /opt/mesh/istio/vs-ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-ing.yaml` contained a drifted/misconfigured value (`legacy-se053.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
