#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/fusion
cat <<'EOF' > /opt/gitops/gitlab/fusion/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-fusio | cicd-gitops-advanced/ci030)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing fusion
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
