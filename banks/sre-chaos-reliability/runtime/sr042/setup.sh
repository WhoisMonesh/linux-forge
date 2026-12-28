#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/geo.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-geo-chao | sre-chaos-reliability/sr042)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR042
spec:
  action: pod-kill
  mode: one
EOF
