#Base image
FROM node:22.22.1-alpine3.22
#------------------------unubtu takes big size------------
#  FROM ubuntu

# --------- install node js in ubuntu-----------
# RUN apt-get update
# RUN apt install -y curl
# RUN curl -sL https://deb.nodesource.com/setup_22.x -o /tmp/nodesource_setup.sh
# RUN bash /tmp/nodesource_setup.sh
# RUN apt install -y nodejs
#------------------------------------------------------#
WORKDIR /home/app
COPY pnpm-lock.yaml pnpm-lock.yaml
COPY package.json package.json
#installing pnpm in unbuntu 
RUN npm install -g pnpm
RUN pnpm install
#Copying the source code to docker image
COPY index.js index.js

COPY Dockerfile Dockerfile

ENV PORT = 8000
EXPOSE 8000

CMD ["pnpm", "start"]
