# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:e6876306777e01f95d630d9668f63e264fc40abcbb619ee453a6e5bee9227589
BASE_IMAGE_DIGEST_3.22-r20 := sha256:ff11c403a4c3c081591f7afdeba64d04b632249ac4c41941d67a1b4e977418a5
BASE_IMAGE_DIGEST_3.23 := sha256:a13f74e39c491bc3533e7bc2d622c05a170ecc1c36c90efb6c83f0d152c3d830
BASE_IMAGE_DIGEST_3.23-r20 := sha256:4413f974f27f026baebb8110d2154ffa00f6c11eac93e0b2e7ebf7aea2dacaf7

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
