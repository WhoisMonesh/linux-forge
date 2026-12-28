#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/ing.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-ing-chao | sre-chaos-reliability/sr053)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR053
spec:
  action: pod-kill
  mode: one
EOF
