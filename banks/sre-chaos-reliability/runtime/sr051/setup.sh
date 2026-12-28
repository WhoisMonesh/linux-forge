#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/idx.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-idx-chao | sre-chaos-reliability/sr051)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR051
spec:
  action: pod-kill
  mode: one
EOF
