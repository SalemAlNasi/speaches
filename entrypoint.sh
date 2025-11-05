#!/bin/bash
set -e

echo "Speaches: Pre-downloading Whisper model..."

# Pre-download the faster-whisper model to avoid runtime failures
# This uses huggingface-hub CLI to download the model
python3 << 'EOF'
import sys
try:
    from huggingface_hub import snapshot_download
    import os
    
    model_id = "Systran/faster-whisper-large-v3"
    cache_dir = os.environ.get('HF_HUB_CACHE', os.path.expanduser("~/.cache/huggingface/hub"))
    
    print(f"Downloading model: {model_id}")
    print(f"Cache directory: {cache_dir}")
    
    snapshot_download(
        repo_id=model_id,
        cache_dir=cache_dir,
        local_files_only=False
    )
    
    print(f"Model {model_id} downloaded successfully!")
    sys.exit(0)
except Exception as e:
    print(f"Error downloading model: {e}")
    print("Will attempt to download on first use...")
    sys.exit(0)
EOF

echo "Speaches: Starting server..."
exec "$@"
