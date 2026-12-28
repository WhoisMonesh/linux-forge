#!/usr/bin/env bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/mail.yaml
# Kubernetes / Cloud-Native Manifest (podchaos-experiment-mail-cha | sre-chaos-reliability/sr059)
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  LEGACY_DRIFT_SR059
spec:
  action: pod-kill
  mode: one
EOF
