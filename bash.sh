# Download and install nvm:
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash

# in lieu of restarting the shell
\. "$HOME/.nvm/nvm.sh"

# Download and install Node.js:
nvm install 26

# Verify the Node.js version:
node -v # Should print "v26.15.1".

# Verify npm version:
npm -v # Should print "11.21.3".
cargo build --locked -p dctx-cli
go -C packages/go generate ./...
go -C packages/go run ./internal/generate -check
go -C packages/go vet ./...
DCTX_TEST_BIN="$PWD/target/debug/dctx-cli" DCTX_REQUIRE_ENGINE_TESTS=1 \
  go -C packages/go test -race -count=1 -timeout 3m -v ./...
