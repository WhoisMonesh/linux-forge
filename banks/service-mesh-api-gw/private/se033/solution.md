```bash
grep -n 'legacy-se033.invalid' /opt/mesh/istio/vs-evt.yaml
sed -i 's|legacy-se033.invalid|evt.svc.cluster.local|g' /opt/mesh/istio/vs-evt.yaml
cat /opt/mesh/istio/vs-evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-evt.yaml` contained a drifted/misconfigured value (`legacy-se033.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
