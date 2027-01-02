#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/chat.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-chat-cha | sre-chaos-reliability/sr020)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
