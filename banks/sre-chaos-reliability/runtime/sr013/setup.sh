#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/boot.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-boot-cha | sre-chaos-reliability/sr013)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR013
spec:
  action: pod-kill
  mode: one
EOF
