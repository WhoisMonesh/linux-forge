#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/theta
cat <<'EOF' > /opt/gitops/gitlab/theta/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-theta | cicd-gitops-advanced/ci007)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing theta
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
