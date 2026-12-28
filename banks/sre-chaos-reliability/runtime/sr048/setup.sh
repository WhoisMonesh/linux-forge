#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/hook.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-hook-cha | sre-chaos-reliability/sr048)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR048
spec:
  action: pod-kill
  mode: one
EOF
