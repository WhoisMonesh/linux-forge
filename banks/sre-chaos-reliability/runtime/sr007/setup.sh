#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/auth.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-auth-cha | sre-chaos-reliability/sr007)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR007
spec:
  action: pod-kill
  mode: one
EOF
