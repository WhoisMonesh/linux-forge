```bash
grep -n 'legacy-se045.invalid' /opt/mesh/istio/vs-grpc.yaml
sed -i 's|legacy-se045.invalid|grpc.svc.cluster.local|g' /opt/mesh/istio/vs-grpc.yaml
cat /opt/mesh/istio/vs-grpc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-grpc.yaml` contained a drifted/misconfigured value (`legacy-se045.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
