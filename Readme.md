```bash
docker build -t <image_name> .

docker run -it --rm \
  -v $(pwd)/openclaw-work:/home/openclaw/work \
  openclaw-sandbox