#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/bus.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-bus-chao | sre-chaos-reliability/sr014)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  slo_budget_unbounded
spec:
  action: pod-kill
  mode: one
EOF
