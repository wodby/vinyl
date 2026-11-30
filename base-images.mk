# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:60a27c0fc00bc1bd2294fde64ab523eddd936bb12b22fcfec5e056ec0b69427a
BASE_IMAGE_DIGEST_3.22-r20 := sha256:ff11c403a4c3c081591f7afdeba64d04b632249ac4c41941d67a1b4e977418a5
BASE_IMAGE_DIGEST_3.23 := sha256:0244f871aff2eafe5494e03191a5a33951a4777a8f077b250dd482daac916baa
BASE_IMAGE_DIGEST_3.23-r20 := sha256:4413f974f27f026baebb8110d2154ffa00f6c11eac93e0b2e7ebf7aea2dacaf7

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
