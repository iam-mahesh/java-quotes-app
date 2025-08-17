#1 Base image

FROM  openjdk:17-jdk-alpine

#2 Working Directory for the app

WORKDIR /app

#3 Copy the code from the HOST to your container (working dir.)

COPY src/Main.java /app/Main.java

COPY quotes.txt quotes.txt

#4 Run the command to install libraries or to commpile code

RUN javac Main.java

#5 Expose the port 

EXPOSE 8000

#6 Serving the application and keep it running  

CMD ["java", "Main"]
