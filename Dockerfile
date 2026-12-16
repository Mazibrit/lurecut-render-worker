FROM node:20-bookworm-slim
RUN apt-get update && apt-get install -y chromium ffmpeg fonts-freefont-ttf unzip --no-install-recommends && rm -rf /var/lib/apt/lists/*
ENV REMOTION_CHROME_EXECUTABLE=/usr/bin/chromium
WORKDIR /app
COPY *.zip .
RUN unzip -o *.zip && rm -f *.zip
RUN npm install
CMD ["npm", "start"]
