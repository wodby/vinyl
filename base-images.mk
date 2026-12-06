# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:8f1ee5ab6cb3cdf912bd4f5f9f43080a5747ec1fffc8601cf2ac28fd240f750d
BASE_IMAGE_DIGEST_3.22-r21 := sha256:24aa0aada6f8ce48203dce5bbde3f34c00551be763f20e611a35d264af28ebaa
BASE_IMAGE_DIGEST_3.23 := sha256:96c9513dab80e43e32c8e0471193c81c7fcd76ff6cfbe9fde86ebc2285c25eea
BASE_IMAGE_DIGEST_3.23-r21 := sha256:dafa435d1cd22f4ae95ddb74ff1306c3769af52991fc6f63d2734fcbc79c8912

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
