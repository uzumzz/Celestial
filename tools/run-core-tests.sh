#!/bin/sh
# Compiles and runs the pure-Java rule tests (no Minecraft needed). Needs a JDK 21+ on the PATH.
set -e
OUT=$(mktemp -d)
javac -d "$OUT" src/main/java/com/genshinmod/core/*.java src/test/java/com/genshinmod/core/CoreTests.java
java -cp "$OUT" com.genshinmod.core.CoreTests
