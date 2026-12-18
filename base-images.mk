# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/alpine
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_3.22 := sha256:b4e9e80e2a2ed261bd1afdc437eaf3bdaf893a2639c92b0887924c74b1f4a851
BASE_IMAGE_DIGEST_3.22-r26 := sha256:b0916f744cf636a60524d05a6c0b9cada963dcee5962ac15992fbd4d52f54400
BASE_IMAGE_DIGEST_3.23 := sha256:5a6a46e5607732b844793c582d1114682e24e954f15370e9d22836e69bef5026
BASE_IMAGE_DIGEST_3.23-r26 := sha256:2f70e19134027415a4295af74c0e9e0ea382e833935c2532b607901e7bbfbda1

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
