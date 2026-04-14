# Pull the bleeding-edge vLLM image (which supports Qwen 3.5)
FROM vllm/vllm-openai:latest

# Set the timeout so RunPod doesn't kill long generation requests
ENV RUNPOD_WEBHOOK_GET_TIMEOUT=60000

# Tell vLLM where to look for the cached model on your Network Volume
ENV HF_HOME=/runpod-volume/huggingface

EXPOSE 8000

# The base image automatically runs the OpenAI API server. 
# We just pass the highly-optimized Blackwell arguments.
CMD ["--model", "Qwen/Qwen3.5-27B-FP8", \
     "--port", "8000", \
     "--trust-remote-code", \
     "--max-model-len", "131072", \
     "--gpu-memory-utilization", "0.95", \
     "--enforce-eager", \
     "--enable-prefix-caching"]
