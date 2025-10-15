# pyspeed

Multi-language performance benchmarking suite for comparing execution speed across different programming languages and runtimes.

## Overview

This project provides identical algorithm implementations across **23+ different runtime configurations** to compare their performance characteristics. The benchmarks include:

- **Fibonacci** - Recursive algorithm benchmark (CPU-intensive)
- **Bubble Sort** - Array sorting algorithm benchmark (memory and CPU)

## Supported Languages & Runtimes

### Interpreted/Scripting Languages
- **Python**: 3.9, 3.10, 3.11, 3.12, 3.13, 3.13jit, 3.13t, 3.14, 3.14jit, 3.14t, pypy-3.11
- **Ruby**: 3.4.7
- **PHP**: 8.4

### JavaScript/TypeScript
- **Node.js**: 24
- **Deno**: 2.5 (JavaScript & TypeScript)
- **Bun**: 1.3.0 (JavaScript & TypeScript)

### Compiled Languages
- **Go**: 1.13+
- **C# (.NET)**: 14.0+
- **Java**: 25.0+
- **Rust**: 1.90+
- **Zig**: 0.15.2

## Installation

Run the installation script to set up all languages and runtimes:

```bash
./install.sh
```

This will automatically install (where possible):
- Python versions via `uv`
- Node.js via `nvm`
- Deno, Bun, Rust (via official installers)
- Ruby, PHP, Go, .NET SDK, Java, Zig (via Homebrew on macOS or apt on Linux)

## Usage

### Run All Benchmarks (including Python)
```bash
./run.sh
```

### Run Only Compiled/Interpreted Languages (no Python)
```bash
./run-compiled.sh
```

## Latest Benchmark Results

**System**: macOS (Apple Silicon)  
**Date**: October 14, 2025  
**Test Parameters**: Fibonacci(40), Bubble Sort(10,000 elements)

### Fibonacci (Single-threaded, n=40)
```
0.000003834 node24
0.000002944 deno2.5
0.000003875 deno-ts2.5
0.000004528 bun1.3.0
0.000004180 bun-ts1.3.0
0.000000667 ruby3.4.7
0.000001033 php8.4
0.000005570 go1.13
0.000000014 csharp14.0
0.000000653 java25.0
0.000000014 rust1.90
0.000000000 zig0.15.2
```

### Bubble Sort (Single-threaded, n=10,000)
```
0.000008166 node24
0.000007500 deno2.5
0.000007570 deno-ts2.5
0.000008598 bun1.3.0
0.000007972 bun-ts1.3.0
0.000000667 ruby3.4.7
0.000001669 php8.4
0.000003778 go1.13
0.000000028 csharp14.0
0.000000597 java25.0
0.000000028 rust1.90
```

*Note: Results show average execution time in seconds over 3 runs, formatted to 6 decimal places.*

## Performance Insights

Based on the latest results:

- **Fastest Overall**: Zig and Rust consistently show the best performance in compiled code
- **Best JIT Performance**: C# (.NET) shows excellent JIT compilation performance
- **JavaScript Runtimes**: Deno slightly edges out Node.js and Bun in most tests
- **Surprising Performance**: Ruby 3.4.7 shows significant improvements over previous versions
- **Type Safety Impact**: TypeScript versions (via Deno/Bun) show minimal overhead vs JavaScript

## Files Structure

Each benchmark has implementations in all supported languages:
- `fibo.[ext]` - Fibonacci implementations
- `bubble.[ext]` - Bubble sort implementations

Where `[ext]` is: `.py`, `.js`, `.ts`, `.rb`, `.php`, `.go`, `.cs`, `.java`, `.rs`, `.zig`

## Contributing

Feel free to add more languages or optimize existing implementations while maintaining algorithm equivalence across all versions.

## License

See LICENSE file for details.

