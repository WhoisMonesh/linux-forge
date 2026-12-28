# Fix CrashLoopBackOff Bad Command (fed)

Kubernetes incident on **`fed`**: fix `broken_cmd` in `/opt/k8s-fix/crash-fed.yaml` to `command: ["/bin/sh"]`.
