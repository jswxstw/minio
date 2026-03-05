#!/bin/bash
set -e

# ============================================
# MinIO Docker 镜像构建脚本
# ============================================

# ---------- 环境变量（按需修改） ----------

# MinIO 发布版本号
export RELEASE="${RELEASE:-RELEASE.2025-02-18T16-25-55Z}"

# 目标架构：amd64 / arm64，默认为当前系统架构
export ARCH="${ARCH:-$(go env GOARCH)}"

# 基础镜像 Tag（TencentOS 版本）
export BASE_IMAGE_TAG="${BASE_IMAGE_TAG:-3.3-v20250808}"

# 镜像仓库地址及名称
export IMAGE_REPO="${IMAGE_REPO:-mirrors.tencent.com/khaos/minio}"

# 镜像 Tag，默认与 RELEASE 一致
export IMAGE_TAG="${IMAGE_TAG:-${RELEASE}}"

# 当架构为 arm64 时，在镜像 Tag 末尾追加 .arm64
if [ "${ARCH}" = "arm64" ]; then
  export IMAGE_TAG="${IMAGE_TAG}.arm64"
fi

# 完整镜像名称
export IMAGE="${IMAGE_REPO}:${IMAGE_TAG}"

# Dockerfile 路径
export DOCKERFILE="${DOCKERFILE:-Dockerfile.release}"

# 构建上下文目录
export BUILD_CONTEXT="${BUILD_CONTEXT:-.}"

# ---------- 构建命令 ----------

echo "============================================"
echo "  MinIO Docker 镜像构建"
echo "============================================"
echo "  RELEASE:       ${RELEASE}"
echo "  ARCH:          ${ARCH}"
echo "  BASE_IMAGE_TAG:${BASE_IMAGE_TAG}"
echo "  IMAGE:         ${IMAGE}"
echo "  DOCKERFILE:    ${DOCKERFILE}"
echo "  BUILD_CONTEXT: ${BUILD_CONTEXT}"
echo "============================================"

docker buildx build --no-cache "${BUILD_CONTEXT}" \
  --platform "linux/${ARCH}" \
  --build-arg RELEASE="${RELEASE}" \
  --build-arg BASE_IMAGE_TAG="${BASE_IMAGE_TAG}" \
  -t "${IMAGE}" \
  -f "${DOCKERFILE}" \
  --load

echo "============================================"
echo "  构建完成！"
echo "  镜像: ${IMAGE}"
echo "============================================"
