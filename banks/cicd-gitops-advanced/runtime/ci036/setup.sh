#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/iron
cat <<'EOF' > /opt/gitops/gitlab/iron/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-iron | cicd-gitops-advanced/ci036)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing iron
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
