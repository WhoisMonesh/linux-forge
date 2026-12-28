# Fix CrashLoopBackOff Bad Command (mail)

Kubernetes incident on **`mail`**: fix `broken_cmd` in `/opt/k8s-fix/crash-mail.yaml` to `command: ["/bin/sh"]`.
