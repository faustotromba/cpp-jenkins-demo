# Immagine base con GCC
FROM gcc:13

# Directory di lavoro dentro il container
WORKDIR /app

# Copia i sorgenti nel container
COPY src/ ./src/

# Compila il programma
RUN g++ -o hello_world ./src/main.cpp

# Comando di default: esegue il binario
CMD ["./hello_world"]