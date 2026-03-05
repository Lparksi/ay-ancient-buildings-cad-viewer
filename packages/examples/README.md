# CAD Viewer Examples

This package serves as a central hub for the CAD Viewer demo.

## Overview

The examples package consolidates the built output from `@mlightcad/cad-viewer-example` into a single static site for local preview and deployment.

## Available Example

### CAD Viewer Demo (`/cad-viewer/`)

A full-featured CAD viewer application built with Vue.js and Element Plus.

## Getting Started

From the project root:

```bash
# Install all dependencies
bun install

# Build all packages
bun run build

# Navigate to examples
cd packages/examples

# Copy built artifacts to public directory
bun run pre-serve

# Serve static files
bun run serve
```

The examples will be available at:

- Main index: `http://localhost:3000`
- CAD Viewer Demo: `http://localhost:3000/cad-viewer/`

## Development Workflow

```bash
# Build CAD Viewer demo only
cd packages/cad-viewer-example && bun run build

# Refresh static files for examples site
cd ../examples && bun run pre-serve
```

## File Structure

```text
packages/examples/
|-- public/
|   |-- index.html          # Main navigation page
|   `-- cad-viewer/         # CAD viewer demo
|-- copyDist.js             # Script to copy built demo and docs
|-- package.json            # Package configuration
`-- README.md               # This file
```

## Scripts

- `pre-serve`: Copies the built CAD Viewer demo and docs into `public/`
- `serve`: Starts a local static server

## License

MIT License - see the main project LICENSE file for details.
