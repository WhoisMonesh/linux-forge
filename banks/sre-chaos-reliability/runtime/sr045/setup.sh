#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/grpc.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-grpc-cha | sre-chaos-reliability/sr045)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR045
spec:
  action: pod-kill
  mode: one
EOF
