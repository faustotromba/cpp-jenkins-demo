FROM gcc:13

# Installa Python3
RUN apt-get update && apt-get install -y python3

WORKDIR /app

COPY src/ ./src/
COPY tests/ ./tests/

# Compila il programma
RUN g++ -o hello_world ./src/main.cpp

CMD ["./hello_world"]