#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-kiosk-ch | sre-chaos-reliability/sr057)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
