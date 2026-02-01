#Use official Node.js image as base
FROM node:20-alpine

#Create app directory
WORKDIR /app

#COPY package files
COPY package*.json ./

#Install app dependencies
RUN npm install

#COPY app files
COPY . .

#Expose application port
EXPOSE 3000

#Start the application
CMD ["node", "index.js"]
