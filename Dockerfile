FROM gcc:13

# Installa Google Test
RUN apt-get update && apt-get install -y \
    cmake \
    libgtest-dev \
    && cd /usr/src/gtest \
    && cmake . \
    && make \
    && cp lib/*.a /usr/lib

WORKDIR /app

COPY src/ ./src/
COPY tests/ ./tests/

# Compila il programma principale
RUN g++ -o hello_world ./src/main.cpp

# Compila ed esegui i test
RUN g++ -o run_tests ./tests/test_main.cpp ./src/main.cpp \
    -lgtest -lgtest_main -pthread \
    -DUNIT_TESTING

CMD ["./hello_world"]