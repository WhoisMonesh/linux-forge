#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/app.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-app-chao | sre-chaos-reliability/sr005)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR005
spec:
  action: pod-kill
  mode: one
EOF
