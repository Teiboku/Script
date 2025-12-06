#!/bin/bash
# ============================================================
# 统一设置 Conda / HuggingFace / PyTorch 缓存目录
# Author: Guan Cong
# ============================================================

BASE_DIR="/root/autodl-tmp/envs"

# 创建目录结构
mkdir -p ${BASE_DIR}/conda_envs
mkdir -p ${BASE_DIR}/conda_pkgs
mkdir -p ${BASE_DIR}/hf_cache
mkdir -p ${BASE_DIR}/torch_cache
mkdir -p ${BASE_DIR}/torch_hub
mkdir -p ${BASE_DIR}/datasets

echo "📁 Created cache directories under ${BASE_DIR}"

# ============================================================
# 1️⃣ Conda 配置
# ============================================================
if command -v conda &> /dev/null; then
    echo "⚙️ Configuring Conda..."
    if [ -f ~/.condarc ]; then
        cp ~/.condarc ~/.condarc.backup
        echo "📦 Backed up existing .condarc"
    fi

    cat > ~/.condarc <<EOF
envs_dirs:
  - ${BASE_DIR}/conda_envs
pkgs_dirs:
  - ${BASE_DIR}/conda_pkgs
EOF
    echo "✅ Conda envs & pkgs paths updated"
else
    echo "⚠️ Conda not found. Please activate it first."
fi

# ============================================================
# 2️⃣ Hugging Face 缓存
# ============================================================
echo "⚙️ Configuring Hugging Face cache..."
export HF_HOME=${BASE_DIR}/hf_cache
export TRANSFORMERS_CACHE=${BASE_DIR}/hf_cache
export DIFFUSERS_CACHE=${BASE_DIR}/hf_cache
export HUGGINGFACE_HUB_CACHE=${BASE_DIR}/hf_cache

# ============================================================
# 3️⃣ PyTorch 缓存
# ============================================================
echo "⚙️ Configuring PyTorch cache..."
export TORCH_HOME=${BASE_DIR}/torch_cache
export TORCH_HUB=${BASE_DIR}/torch_hub

# ============================================================
# 4️⃣ Datasets / torchvision / huggingface_datasets 缓存
# ============================================================
echo "⚙️ Configuring Datasets cache..."
export HF_DATASETS_CACHE=${BASE_DIR}/datasets
export DATASET_CACHE_DIR=${BASE_DIR}/datasets
export XDG_CACHE_HOME=${BASE_DIR}/datasets

# ============================================================
# 5️⃣ 写入 ~/.bashrc 保持持久化
# ============================================================
if ! grep -q "HF_HOME" ~/.bashrc; then
cat <<EOF >> ~/.bashrc

# ===== Custom Cache Paths (AutoDL unified) =====
export HF_HOME=${BASE_DIR}/hf_cache
export TRANSFORMERS_CACHE=${BASE_DIR}/hf_cache
export DIFFUSERS_CACHE=${BASE_DIR}/hf_cache
export HUGGINGFACE_HUB_CACHE=${BASE_DIR}/hf_cache
export TORCH_HOME=${BASE_DIR}/torch_cache
export TORCH_HUB=${BASE_DIR}/torch_hub
export HF_DATASETS_CACHE=${BASE_DIR}/datasets
export DATASET_CACHE_DIR=${BASE_DIR}/datasets
export XDG_CACHE_HOME=${BASE_DIR}/datasets
EOF
echo "✅ Added cache path settings to ~/.bashrc"
else
echo "ℹ️ Cache settings already exist in ~/.bashrc"
fi

# ============================================================
# 6️⃣ 重载配置
# ============================================================
source ~/.bashrc
echo "🔄 Reloaded .bashrc"

# ============================================================
# 7️⃣ Summary
# ============================================================
echo ""
echo "🎉 All cache paths configured successfully!"
echo "Conda envs:       ${BASE_DIR}/conda_envs"
echo "Conda pkgs:       ${BASE_DIR}/conda_pkgs"
echo "HF cache:         ${BASE_DIR}/hf_cache"
echo "PyTorch cache:    ${BASE_DIR}/torch_cache"
echo "Torch hub:        ${BASE_DIR}/torch_hub"
echo "Datasets:         ${BASE_DIR}/datasets"
