#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/kite
cat <<'EOF' > /opt/gitops/gitlab/kite/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-kite | cicd-gitops-advanced/ci040)
stages: [test, build, deploy]
LEGACY_DRIFT_CI040
  stage: test
  script:
    - echo testing kite
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
