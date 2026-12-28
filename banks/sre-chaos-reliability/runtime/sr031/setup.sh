#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/edge.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-edge-cha | sre-chaos-reliability/sr031)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR031
spec:
  action: pod-kill
  mode: one
EOF
