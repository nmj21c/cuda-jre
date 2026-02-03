# Cuda + jre


## build 
```bash
docker build -t nmj21c/cuda-jre:12.8.1_21 .
```

## push (need dokcerhub login : docker login)
```bash
docker push nmj21c/cuda-jre:12.8.1_21
```


## run test
```bash
docker run --rm --gpus all nmj21c/cuda-jre:12.8.1_21 nvidia-smi
```
