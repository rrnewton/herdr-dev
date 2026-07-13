# Makefile for the herdr TypeScript project.
#
# Build orchestration lives here. The npm scripts in package.json mirror these
# targets, but `make` is the canonical entry point for building and checking.

# Local tsc from node_modules; avoids depending on a global/npx install.
TSC := ./node_modules/.bin/tsc

.DEFAULT_GOAL := all

.PHONY: all deps typecheck build clean

## all: typecheck then build (default target)
all: typecheck build

## deps: install project dependencies
deps:
	npm install

## typecheck: run the TypeScript type checker without emitting output
typecheck:
	$(TSC) --noEmit

## build: type-check, then compile TypeScript sources to dist/
build: typecheck
	$(TSC)

## clean: remove build artifacts
clean:
	rm -rf dist
