#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/carbon
cat <<'EOF' > /opt/gitops/gitlab/carbon/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-carbo | cicd-gitops-advanced/ci013)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing carbon
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
