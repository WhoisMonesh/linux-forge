#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/gamma
cat <<'EOF' > /opt/gitops/gitlab/gamma/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-gamma | cicd-gitops-advanced/ci003)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing gamma
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
