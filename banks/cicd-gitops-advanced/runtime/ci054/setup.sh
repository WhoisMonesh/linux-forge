#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/nova
cat <<'EOF' > /opt/gitops/gitlab/nova/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-nova | cicd-gitops-advanced/ci054)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing nova
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
