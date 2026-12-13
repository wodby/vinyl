# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:c33322863c37aa576973455d2d8737db6cd6df521793c412bf576c926ab995cc
BASE_IMAGE_DIGEST_3.22-r24 := sha256:654b1464c71e24ce5b5d2d83eb6d47d88c6d979d88faa539427f84f0b848e298
BASE_IMAGE_DIGEST_3.23 := sha256:b8bab882a258f397e7dab015517ec44c087df8949bae19fed9b9c00ee14f54cc
BASE_IMAGE_DIGEST_3.23-r24 := sha256:b8bf97a14602cbcf4608aee198cb42c5debe6abc01df15c9fce5e7583803a349

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
