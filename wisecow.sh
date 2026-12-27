
#!/usr/bin/env bash

set -e

SRVPORT=4499

# Check application dependencies
prerequisites() {
    for cmd in fortune cowsay nc; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            echo "Error: $cmd is not installed"
            exit 1
        fi
    done
}

# Generate Wisecow response
handleRequest() {
    local wisdom
    wisdom=$(fortune)

    printf 'HTTP/1.1 200 OK\r\n'
    printf 'Content-Type: text/html; charset=UTF-8\r\n'
    printf 'Connection: close\r\n'
    printf '\r\n'

    printf '<html><body><pre>'
    cowsay "$wisdom"
    printf '</pre></body></html>\n'
}

# Start application server
main() {
    prerequisites

    echo "Wisecow application running on port $SRVPORT..."

    while true; do
        handleRequest | nc -l -p "$SRVPORT" -q 1
        sleep 0.01
    done
}

main
