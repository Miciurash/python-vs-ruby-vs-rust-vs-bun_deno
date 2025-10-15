#!/bin/bash
source versions.sh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
export PATH=$PATH:$HOME/.cargo/bin:$HOME/.deno/bin:$HOME/.bun/bin:$HOME/.zig
RUST_VERSION=$(rustc --version | grep -o "[1-9]\+\.[0-9]\+")

run() {
    APP=$1
    shift

    if [ "$1" == "1" ]; then
        echo $APP "(single-threaded)"
    else
        echo $APP "($1 threads)"
    fi
    echo --

    # python
    for VERSION in $PY_VERSIONS; do
        export UV_PYTHON=$VERSION
        venv/bin/uv run python $APP.py $VERSION $*
        if [[ $PYJIT_VERSIONS =~ $VERSION ]]; then
            PYTHON_JIT=1 venv/bin/uv run python $APP.py ${VERSION}jit $*
        fi
    done

    if [ "$1" == "1" ]; then
        # node
        node $APP.js "node$NODE_VERSION" $*

        # deno (JavaScript)
        if command -v deno &> /dev/null; then
            deno run $APP.js "deno$DENO_VERSION" $*
        fi

        # deno (TypeScript)
        if command -v deno &> /dev/null; then
            deno run $APP.ts "deno-ts$DENO_VERSION" $*
        fi

        # bun (JavaScript)
        if command -v bun &> /dev/null; then
            bun run $APP.js "bun$BUN_VERSION" $*
        fi

        # bun (TypeScript)
        if command -v bun &> /dev/null; then
            bun run $APP.ts "bun-ts$BUN_VERSION" $*
        fi

        # ruby
        if command -v ruby &> /dev/null; then
            ruby $APP.rb "ruby$RUBY_VERSION" $*
        fi

        # php
        if command -v php &> /dev/null; then
            php $APP.php "php$PHP_VERSION" $*
        fi

        # go
        if command -v go &> /dev/null; then
            go build -o $APP-go $APP.go 2>/dev/null
            ./$APP-go "go$GO_VERSION" $*
            rm -f $APP-go
        fi

        # c#
        if command -v dotnet &> /dev/null; then
            dotnet build -c Release $APP.cs -o . 2>/dev/null 1>&2
            if [ -f "./$APP" ]; then
                ./$APP "csharp$CSHARP_VERSION" $*
                rm -f ./$APP ./$APP.dll ./$APP.pdb ./$APP.deps.json ./$APP.runtimeconfig.json
            fi
        fi

        # java
        if command -v java &> /dev/null && command -v javac &> /dev/null; then
            APP_CAPITALIZED="$(echo ${APP:0:1} | tr '[:lower:]' '[:upper:]')${APP:1}"
            javac ${APP_CAPITALIZED}.java 2>/dev/null
            if [ -f "${APP_CAPITALIZED}.class" ]; then
                java ${APP_CAPITALIZED} "java$JAVA_VERSION" $*
                rm -f ${APP_CAPITALIZED}.class
            fi
        fi

        # rust
        rustc -O $APP.rs
        ./$APP "rust$RUST_VERSION" $*

        # zig
        if command -v zig &> /dev/null; then
            zig build-exe $APP.zig -O ReleaseFast -femit-bin=$APP-zig 2>/dev/null
            ./$APP-zig "zig$ZIG_VERSION" $*
            rm -f $APP-zig $APP-zig.o
        fi
    fi

    echo ""
}

run fibo 1 40
run bubble 1 10000
run fibo 4 40
run bubble 4 10000
