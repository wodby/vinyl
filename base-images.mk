# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:834e8ea06d64b9ffb3896c5ac67642d3c64d8618d800abf539866ed3177a5693
BASE_IMAGE_DIGEST_3.22-r21 := sha256:24aa0aada6f8ce48203dce5bbde3f34c00551be763f20e611a35d264af28ebaa
BASE_IMAGE_DIGEST_3.23 := sha256:edc689c83861fafe362d557e8d21cdea69631467e0323168731d8b0640eb112e
BASE_IMAGE_DIGEST_3.23-r21 := sha256:dafa435d1cd22f4ae95ddb74ff1306c3769af52991fc6f63d2734fcbc79c8912

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
