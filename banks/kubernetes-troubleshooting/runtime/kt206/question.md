# Fix Service Selector Mismatch (chat)

Service **`chat-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-chat.yaml` points to `wrong-label` instead of `chat`.

Update the selector so it reads `app: chat`.
