```bash
sed -i 's|wrong-label|ha|g' /opt/k8s-fix/svc-ha.yaml
cat /opt/k8s-fix/svc-ha.yaml
```

**Why:** Replacing `wrong-label` with `ha` restores valid configuration (`app: ha`) without duplicating keys or corrupting the file.
