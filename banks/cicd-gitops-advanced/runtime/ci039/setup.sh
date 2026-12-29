#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/kernel
cat <<'EOF' > /opt/gitops/gitlab/kernel/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-kerne | cicd-gitops-advanced/ci039)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing kernel
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
