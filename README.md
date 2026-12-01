# C++ Trading Engine

[![C++20](https://img.shields.io/badge/C%2B%2B-20-blue.svg)](https://en.cppreference.com/w/cpp/20)
[![CMake](https://img.shields.io/badge/Build-CMake-red.svg)](https://cmake.org/)
[![Tests](https://img.shields.io/badge/Tests-GoogleTest-green.svg)](https://github.com/google/googletest)

A C++20 limit order book implementing price-time priority matching, order management, partial execution and performance benchmarking.

## Overview

This project implements the core functionality of a simplified electronic trading engine.

The engine maintains a limit order book containing buy and sell orders, matches compatible orders according to price-time priority, and generates trade records when orders execute.

The primary aim is to explore efficient data structures, algorithm design, C++ programming, automated testing and performance measurement.

## Features

- Limit order book: Maintains separate buy and sell sides.
- Price-time priority: Prioritises the highest buy price and lowest sell price, using arrival order to resolve orders at the same price.
- Order matching: Matches incoming orders against compatible resting orders.
- Partial execution: Supports orders being partially filled, with remaining quantities retained in the book.
- Trade generation: Records executed trades using the resting order's price.
- Order retrieval: Retrieves active orders using an indexed lookup.
- Order cancellation: Supports cancellation of active orders.
- Input validation: Rejects invalid orders and duplicate active order IDs.
- Automated testing: Uses GoogleTest to validate core order-book behaviour.
- Performance benchmarking: Measures insertion, lookup, cancellation and matching workloads.

## Technologies

| Technology | Purpose |
|---|---|
| C++20 | Core implementation |
| STL | Data structures and algorithms |
| CMake | Build configuration |
| GoogleTest | Automated unit testing |
| `<chrono>` | Performance measurement |
| Git and GitHub | Version control |

## Architecture

The implementation separates the order model, trade model, order-location index and order-book logic.

### Data structures

- `std::map`: Maintains price levels in sorted order.
- `std::list`: Stores orders at each price level, preserving arrival order and allowing constant-time erasure using an existing iterator.
- `std::unordered_map`: Maps active order IDs to their locations in the order book.

### Order-book organisation

**Buy side (bids)**
- Highest price first.
- Earlier orders execute first at the same price.

**Sell side (asks)**
- Lowest price first.
- Earlier orders execute first at the same price.

### Matching behaviour

When a new BUY order arrives, it is matched against the lowest available SELL price, provided that the sell price does not exceed the incoming buy limit.

When a new SELL order arrives, it is matched against the highest available BUY price, provided that the buy price meets or exceeds the incoming sell limit.

Trades execute at the resting order's price. Any unfilled incoming quantity is added to the corresponding side of the book.

## Project structure

```text
Trading-Engine/
│
├── include/
│   ├── Order.h
│   ├── Trade.h
│   ├── OrderBook.h
│   └── OrderLocation.h
│
├── src/
│   ├── main.cpp
│   └── OrderBook.cpp
│
├── tests/
│   └── test_order_book.cpp
│
├── benchmarks/
│   └── benchmark_order_book.cpp
│
├── CMakeLists.txt
├── .gitignore
└── README.md
```

## Building the project

### Prerequisites

- C++20-compatible compiler
- CMake
- Git

GoogleTest is configured through CMake FetchContent, so an internet connection is needed when CMake downloads the dependency for the first time.

### Clone the repository

```bash
git clone https://github.com/hs-creates/Trading-Engine.git

cd Trading-Engine
```

### Configure and build

```bash
cmake -S . -B build

cmake --build build
```

### Run the trading engine

```bash
./build/trading_engine
```

## Running the tests

The project uses GoogleTest for automated testing.

Build the project and run:

```bash
ctest --test-dir build --output-on-failure
```

The current test suite contains 12 tests covering:

1. Adding and retrieving buy orders.
2. Matching compatible buy and sell orders.
3. Best-price execution priority.
4. FIFO execution at the same price.
5. Order cancellation and index updates.
6. Cancellation of unknown orders.
7. Duplicate active order ID validation.
8. Invalid order validation.
9. Orders with incompatible prices.
10. Cancellation from the middle of a price level.
11. Removal of empty price levels.
12. Cancellation of partially filled orders.

## Performance benchmarking

A custom benchmarking executable measures four operations:

- Order insertion
- Order lookup
- Order cancellation
- Order matching

The benchmark uses `std::chrono::steady_clock` to measure execution time and calculate average latency and throughput.

### Run benchmarks

Build the Release configuration:

```bash
cmake -S . -B build-release -DCMAKE_BUILD_TYPE=Release

cmake --build build-release --target order_book_benchmark
```

Execute:

```bash
./build-release/order_book_benchmark
```

The current benchmark uses workloads of 100,000 orders. The lookup benchmark performs 20 repetitions of 100,000 lookups and reports a checksum.

**Benchmarking note:** Results are dependent on hardware, compiler, build configuration and workload. The current implementation provides an initial performance baseline rather than a comprehensive production performance evaluation.

## Design considerations

### Price-time priority

The order book prioritises price before arrival time. This ensures that the most competitive orders execute first while maintaining FIFO ordering within each price level.

### Efficient order cancellation

Each active order is indexed by its unique ID. Its location stores the price level, side and list iterator.

This avoids scanning an entire price-level queue when cancelling an order.

### Integer-based prices

Prices are represented using integer values rather than floating-point numbers to avoid floating-point precision issues.

For example, a price of £150.00 can be represented as `15000` in pence.

### Complexity considerations

The implementation uses different data structures for different operations:

- Order lookup: expected O(1) hash-table lookup.
- Price-level access: O(log P), where P is the number of price levels.
- Order cancellation: expected O(1) index lookup, O(log P) price-level lookup and O(1) list erasure.
- Matching: depends on the number of price levels and resting orders processed.

These are data-structure-level complexity estimates; actual runtime also depends on allocation, cache behaviour and workload.

## Current limitations

This project is an educational trading-engine implementation, not a production exchange.

Current scope does not include:

- Market orders.
- Network communication or exchange connectivity.
- Concurrent order processing.
- Persistent order storage.
- Production-grade market data feeds.
- Comprehensive latency profiling under realistic market conditions.

## Future improvements

Potential extensions include:

- Market order support.
- Order-book snapshots and market depth.
- Trade history and reporting.
- More realistic multi-price-level benchmark workloads.
- Comparison of alternative order-book data structures.
- Memory allocation and cache-locality optimisation.
- Continuous integration and automated testing.

## Author

Developed as a personal C++ systems-programming project to explore data structures, algorithms, order matching, software testing and performance engineering.

GitHub: [hs-creates](https://github.com/hs-creates)
