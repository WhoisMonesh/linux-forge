#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/crm.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-crm-chao | sre-chaos-reliability/sr025)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR025
spec:
  action: pod-kill
  mode: one
EOF
