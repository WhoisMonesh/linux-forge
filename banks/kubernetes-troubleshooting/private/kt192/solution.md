```bash
sed -i 's|wrong-label|arch|g' /opt/k8s-fix/svc-arch.yaml
cat /opt/k8s-fix/svc-arch.yaml
```

**Why:** Replacing `wrong-label` with `arch` restores valid configuration (`app: arch`) without duplicating keys or corrupting the file.
