```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-grpc.yaml
sed -i 's|wrong-label|grpc|g' /opt/k8s-fix/svc-grpc.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `grpc` restores valid configuration (`app: grpc`) without duplicating keys or corrupting the file.
