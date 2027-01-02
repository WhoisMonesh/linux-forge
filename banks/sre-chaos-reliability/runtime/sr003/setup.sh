#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/alert.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-alert-ch | sre-chaos-reliability/sr003)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
