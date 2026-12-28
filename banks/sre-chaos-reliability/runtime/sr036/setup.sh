#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/file.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-file-cha | sre-chaos-reliability/sr036)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR036
spec:
  action: pod-kill
  mode: one
EOF
