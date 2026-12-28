# Fix CrashLoopBackOff Bad Command (chat)

Kubernetes incident on **`chat`**: fix `broken_cmd` in `/opt/k8s-fix/crash-chat.yaml` to `command: ["/bin/sh"]`.
