#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/auto.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-auto-cha | sre-chaos-reliability/sr008)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR008
spec:
  action: pod-kill
  mode: one
EOF
