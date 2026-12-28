```bash
grep -n 'legacy-se003.invalid' /opt/mesh/istio/vs-alert.yaml
sed -i 's|legacy-se003.invalid|alert.svc.cluster.local|g' /opt/mesh/istio/vs-alert.yaml
cat /opt/mesh/istio/vs-alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-alert.yaml` contained a drifted/misconfigured value (`legacy-se003.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
