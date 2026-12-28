```bash
grep -n 'legacy-se047.invalid' /opt/mesh/istio/vs-ha.yaml
sed -i 's|legacy-se047.invalid|ha.svc.cluster.local|g' /opt/mesh/istio/vs-ha.yaml
cat /opt/mesh/istio/vs-ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-ha.yaml` contained a drifted/misconfigured value (`legacy-se047.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
