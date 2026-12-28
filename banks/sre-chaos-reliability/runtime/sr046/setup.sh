#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/gw.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-gw-chaos | sre-chaos-reliability/sr046)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR046
spec:
  action: pod-kill
  mode: one
EOF
