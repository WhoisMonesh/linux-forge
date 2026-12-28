```bash
grep -n 'legacy-se056.invalid' /opt/mesh/istio/vs-key.yaml
sed -i 's|legacy-se056.invalid|key.svc.cluster.local|g' /opt/mesh/istio/vs-key.yaml
cat /opt/mesh/istio/vs-key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-key.yaml` contained a drifted/misconfigured value (`legacy-se056.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
