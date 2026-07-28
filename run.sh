#!/bin/bash
# ==========================================================
#  run.sh  -  Compiles and runs the Eye Hospital app
#             (Linux / macOS version)
# ==========================================================
#  Usage:
#     chmod +x run.sh   (only needed the first time)
#     ./run.sh
# ==========================================================

echo "Compiling Java source files..."
mkdir -p out
find src -name "*.java" > sources.txt
javac -cp "lib/sqlite-jdbc.jar" -d out @sources.txt

if [ $? -ne 0 ]; then
    echo ""
    echo "Compilation failed. Please check the error messages above."
    exit 1
fi

echo "Compilation successful. Starting application..."
java -cp "out:lib/sqlite-jdbc.jar" com.eyehospital.Main
