FROM node:20-bookworm-slim
RUN apt-get update && apt-get install -y chromium ffmpeg fonts-freefont-ttf unzip --no-install-recommends && rm -rf /var/lib/apt/lists/*
ENV REMOTION_CHROME_EXECUTABLE=/usr/bin/chromium
WORKDIR /app
COPY lurecut-render-worker-v2.zip .
RUN unzip -o lurecut-render-worker-v2.zip && rm lurecut-render-worker-v2.zip
RUN npm install
CMD ["npm", "start"]

