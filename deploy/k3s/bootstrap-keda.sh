#!/usr/bin/env bash
set -euo pipefail

KEDA_VERSION="${KEDA_VERSION:-v2.16.1}"
KCFG="${KUBECONFIG:-$(pwd)/.data/k3s/kubeconfig.yaml}"

echo "==> Waiting for k3s kubeconfig at ${KCFG}..."
for _ in $(seq 1 45); do
  [ -s "$KCFG" ] && break
  sleep 2
done
[ -s "$KCFG" ] || { echo "ERROR: kubeconfig not found at ${KCFG}"; exit 1; }

export KUBECONFIG="$KCFG"

echo "==> Waiting for Kubernetes API & node Ready..."
for _ in $(seq 1 45); do
  if kubectl get nodes 2>/dev/null | grep -q " Ready"; then
    break
  fi
  sleep 2
done

echo "==> Installing REAL KEDA ${KEDA_VERSION}..."
kubectl apply --server-side -f "https://github.com/kedacore/keda/releases/download/${KEDA_VERSION}/keda-${KEDA_VERSION#v}.yaml"

echo "==> Waiting for keda-operator rollout..."
kubectl -n keda rollout status deployment/keda-operator --timeout=180s
kubectl -n keda rollout status deployment/keda-operator-metrics-apiserver --timeout=180s

echo ""
echo "✓ Real k3s + KEDA ${KEDA_VERSION} cluster is READY!"
echo "  export KUBECONFIG=${KCFG}"
echo "  kubectl apply -f deploy/k3s/sample-keda-scaledobject.yaml"
echo "  kubectl get scaledobjects -n keda-demo"
