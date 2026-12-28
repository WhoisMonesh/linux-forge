```bash
sed -i 's|wrong-label|grpc|g' /opt/k8s-fix/svc-grpc.yaml
cat /opt/k8s-fix/svc-grpc.yaml
```

**Why:** Replacing `wrong-label` with `grpc` restores valid configuration (`app: grpc`) without duplicating keys or corrupting the file.
