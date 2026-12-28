#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/inv.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-inv-chao | sre-chaos-reliability/sr054)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR054
spec:
  action: pod-kill
  mode: one
EOF
