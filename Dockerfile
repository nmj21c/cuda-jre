# 1. 베이스 이미지 설정 (NVIDIA CUDA 12.8.1 + cuDNN + Ubuntu 24.04)
FROM nvidia/cuda:12.8.1-cudnn-runtime-ubuntu24.04

# 2. 메인테이너 정보 (선택 사항)
LABEL maintainer="nmj21c <nmj21c@gmail.com>"

# 3. 환경 변수 설정 (비대화형 설치 및 타임존 지정)
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Seoul

# 4. 필수 패키지 업데이트 및 JRE 21, 타임존 설정 도구 설치
RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-21-jre-headless \
    tzdata \
    curl \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 5. 자바 환경 변수 설정 (선택 사항)
ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# 6. 설치 확인 명령 (컨테이너 실행 시 버전 출력)
CMD ["java", "-version"]
