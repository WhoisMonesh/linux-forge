#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/data.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-data-cha | sre-chaos-reliability/sr027)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR027
spec:
  action: pod-kill
  mode: one
EOF
