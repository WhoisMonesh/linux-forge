#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/flow.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-flow-cha | sre-chaos-reliability/sr039)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR039
spec:
  action: pod-kill
  mode: one
EOF
