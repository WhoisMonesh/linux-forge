```bash
grep -n 'legacy-se046.invalid' /opt/mesh/istio/vs-gw.yaml
sed -i 's|legacy-se046.invalid|gw.svc.cluster.local|g' /opt/mesh/istio/vs-gw.yaml
cat /opt/mesh/istio/vs-gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-gw.yaml` contained a drifted/misconfigured value (`legacy-se046.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
