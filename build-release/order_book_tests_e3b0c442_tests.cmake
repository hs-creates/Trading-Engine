add_test([=[OrderBookTests.AddsAndRetrievesBuyOrder]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.AddsAndRetrievesBuyOrder]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.AddsAndRetrievesBuyOrder]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:8]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.MatchesCompatibleBuyAndSellOrders]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.MatchesCompatibleBuyAndSellOrders]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.MatchesCompatibleBuyAndSellOrders]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:34]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.MatchesBestSellPriceFirst]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.MatchesBestSellPriceFirst]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.MatchesBestSellPriceFirst]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:72]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.MatchesEarlierOrderFirstAtSamePrice]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.MatchesEarlierOrderFirstAtSamePrice]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.MatchesEarlierOrderFirstAtSamePrice]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:112]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.CancelsOrderAndUpdatesIndex]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.CancelsOrderAndUpdatesIndex]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.CancelsOrderAndUpdatesIndex]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:157]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.ReturnsFalseWhenCancellingUnknownOrder]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.ReturnsFalseWhenCancellingUnknownOrder]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.ReturnsFalseWhenCancellingUnknownOrder]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:182]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.RejectsDuplicateActiveOrderIDs]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.RejectsDuplicateActiveOrderIDs]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.RejectsDuplicateActiveOrderIDs]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:189]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.RejectsInvalidOrders]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.RejectsInvalidOrders]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.RejectsInvalidOrders]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:215]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.DoesNotMatchOrdersWithIncompatiblePrices]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.DoesNotMatchOrdersWithIncompatiblePrices]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.DoesNotMatchOrdersWithIncompatiblePrices]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:255]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.CancelOrderFromMiddleOfPriceLevel]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.CancelOrderFromMiddleOfPriceLevel]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.CancelOrderFromMiddleOfPriceLevel]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:283]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.CancelLastOrderRemovesPriceLevel]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.CancelLastOrderRemovesPriceLevel]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.CancelLastOrderRemovesPriceLevel]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:309]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[OrderBookTests.PartiallyFilledOrderCanStillBeCancelled]=]  /Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests [==[--gtest_filter=OrderBookTests.PartiallyFilledOrderCanStillBeCancelled]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[OrderBookTests.PartiallyFilledOrderCanStillBeCancelled]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release/order_book_tests]==]
    DEF_SOURCE_LINE [==[/Users/harshitasingh/cpp-high-performance-trading-engine/tests/test_order_book.cpp:330]==]
    WORKING_DIRECTORY [==[/Users/harshitasingh/cpp-high-performance-trading-engine/build-release]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
set(order_book_tests_TESTS [==[OrderBookTests.AddsAndRetrievesBuyOrder]==] [==[OrderBookTests.MatchesCompatibleBuyAndSellOrders]==] [==[OrderBookTests.MatchesBestSellPriceFirst]==] [==[OrderBookTests.MatchesEarlierOrderFirstAtSamePrice]==] [==[OrderBookTests.CancelsOrderAndUpdatesIndex]==] [==[OrderBookTests.ReturnsFalseWhenCancellingUnknownOrder]==] [==[OrderBookTests.RejectsDuplicateActiveOrderIDs]==] [==[OrderBookTests.RejectsInvalidOrders]==] [==[OrderBookTests.DoesNotMatchOrdersWithIncompatiblePrices]==] [==[OrderBookTests.CancelOrderFromMiddleOfPriceLevel]==] [==[OrderBookTests.CancelLastOrderRemovesPriceLevel]==] [==[OrderBookTests.PartiallyFilledOrderCanStillBeCancelled]==])
