#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/lens
cat <<'EOF' > /opt/gitops/gitlab/lens/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-lens | cicd-gitops-advanced/ci044)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing lens
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
