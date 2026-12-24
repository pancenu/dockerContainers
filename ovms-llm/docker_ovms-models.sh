docker run -d \
  --name ovms-llm-Q \
  --restart unless-stopped \
  --user $(id -u):$(id -g) \
  --device /dev/dri \
  --group-add=$(stat -c "%g" /dev/dri/render* | head -n 1) \
  -p 8000:8000 \
  -v /media/shared/docker/ovms-llm/ovms-models:/models:rw \
  -e GIT_SERVER_TIMEOUT_MS=4000 \
  openvino/model_server:latest-gpu \
  --source_model OpenVINO/Qwen2.5-7B-Instruct-int4-ov \
  --model_repository_path /models \
  --task text_generation \
  --rest_port 8000 \
  --target_device GPU \
  --cache_size 4
