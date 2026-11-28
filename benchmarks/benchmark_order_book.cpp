
#include "OrderBook.h"

#include <chrono>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <vector>

using Clock = std::chrono::steady_clock;

constexpr std::size_t NUM_ORDERS = 100000;


// Print benchmark results
void printResults(
    const std::string& name,
    std::size_t operations,
    Clock::duration elapsed)
{
    double seconds =
        std::chrono::duration<double>(elapsed).count();

    double milliseconds =
        std::chrono::duration<double, std::milli>(elapsed).count();

    double nanosecondsPerOperation =
        std::chrono::duration<double, std::nano>(elapsed).count()
        / operations;

    double throughput = operations / seconds;

    std::cout << "\n" << name << "\n";

    std::cout << "Operations: "
              << operations << "\n";

    std::cout << "Total time: "
              << milliseconds << " ms\n";

    std::cout << "Average latency: "
              << nanosecondsPerOperation << " ns\n";

    std::cout << "Throughput: "
              << std::fixed << std::setprecision(2)
              << throughput << " operations/second\n";
}


// BENCHMARK 1: ORDER INSERTION
void benchmarkInsertion()
{
    OrderBook book;

    auto start = Clock::now();

    for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
    {
        Order order{
            i,
            Side::BUY,
            10000,
            10,
            i
        };

        book.addOrder(order);
    }

    auto end = Clock::now();

    printResults(
        "ORDER INSERTION",
        NUM_ORDERS,
        end - start
    );

    std::cout << "Orders remaining: "
              << book.getOrderCount() << "\n";
}


// BENCHMARK 2: ORDER LOOKUP

void benchmarkLookup()
{
    OrderBook book;

    for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
    {
        book.addOrder({
            i,
            
            Side::BUY,
            10000,
            10,
            i
        });
    }

    // Warm-up lookups
    for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
    {
        book.getOrder(i);
    }

    constexpr std::size_t REPETITIONS = 20;

    std::uint64_t checksum = 0;

    auto start = Clock::now();

    for (std::size_t repetition = 0;
         repetition < REPETITIONS;
         ++repetition)
    {
        for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
        {
            auto order = book.getOrder(i);

            if (order.has_value())
            {
                checksum += order->quantity;
            }
        }
    }

    auto end = Clock::now();

    const std::size_t totalOperations =
        NUM_ORDERS * REPETITIONS;

    printResults(
        "ORDER LOOKUP",
        totalOperations,
        end - start
    );

    std::cout << "Checksum: "
              << checksum << "\n";
}



// BENCHMARK 3: ORDER CANCELLATION
void benchmarkCancellation()
{
    OrderBook book;

    // Populate the order book
    for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
    {
        book.addOrder({
            i,
            Side::BUY,
            10000,
            10,
            i
        });
    }

    auto start = Clock::now();

    std::size_t successfulCancellations = 0;

    for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
    {
        if (book.cancelOrder(i))
        {
            ++successfulCancellations;
        }
    }

    auto end = Clock::now();

    printResults(
        "ORDER CANCELLATION",
        NUM_ORDERS,
        end - start
    );

    std::cout << "Successful cancellations: "
              << successfulCancellations << "\n";

    std::cout << "Orders remaining: "
              << book.getOrderCount() << "\n";
}


// BENCHMARK 4: ORDER MATCHING
void benchmarkMatching()
{
    OrderBook book;

    // Add 100,000 resting SELL orders
    for (std::size_t i = 1; i <= NUM_ORDERS; ++i)
    {
        book.addOrder({
            i,
            Side::SELL,
            10000,
            1,
            i
        });
    }

    // One incoming BUY order matches all 100,000 SELL orders
    auto start = Clock::now();

    std::vector<Trade> trades = book.addOrder({
        NUM_ORDERS + 1,
        Side::BUY,
        10000,
        static_cast<int64_t>(NUM_ORDERS),
        NUM_ORDERS + 1
    });

    auto end = Clock::now();

    printResults(
        "ORDER MATCHING",
        trades.size(),
        end - start
    );

    std::cout << "Trades executed: "
              << trades.size() << "\n";

    std::cout << "Orders remaining: "
              << book.getOrderCount() << "\n";
}


// MAIN
int main()
{
    std::cout << "====================================\n";
    std::cout << " TRADING ENGINE PERFORMANCE TEST\n";
    std::cout << "====================================\n";

    std::cout << "\nOrders per benchmark: "
              << NUM_ORDERS << "\n";

    benchmarkInsertion();

    benchmarkLookup();

    benchmarkCancellation();

    benchmarkMatching();

    std::cout << "\n====================================\n";
    std::cout << " BENCHMARKING COMPLETED\n";
    std::cout << "====================================\n";

    return 0;
}
