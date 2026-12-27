---
title: Optimizing Inventory Search Performance
categories: [Projects, Algorithms]
tags: [java, android, algorithms, performance, junit, benchmarking]
description: Evaluating search implementations and reducing repetitive string processing in an Android inventory management application.
---

## Overview

As inventory datasets grow, search performance becomes an increasingly
important consideration.

I implemented and evaluated two approaches to searching inventory
records within my Warehouse Inventory Management System. The goal was
to provide responsive search functionality while evaluating the
performance and resource trade-offs associated with each implementation.

## Linear Search

The initial implementation used a conventional linear search to
examine inventory records individually.

Each search compared the query against the inventory item's name and
description, performing case-insensitive comparisons to identify
partial matches.

Although this approach was functional, it required repeated string
normalization during every search operation.

## Preprocessed Search Index

To reduce repetitive processing, I developed an alternative
implementation using a dedicated InventorySearchIndex class.

This implementation precomputes lowercase versions of inventory names
and descriptions when the search index is constructed. Subsequent
searches can then operate on the prepared data without repeatedly
normalizing the same strings.

The index is rebuilt whenever updated inventory data is retrieved
from the backend, ensuring that search results remain consistent
with the current inventory.

## Algorithm Complexity

| Characteristic         | Linear Search      | Preprocessed Search       |
| ---------------------- | ------------------ | ------------------------- |
| Search time complexity | O(n)               | O(n)                      |
| Initial preparation    | None               | O(n)                      |
| Additional storage     | Minimal            | O(n)                      |
| String normalization   | During each search | During index construction |

Both implementations maintain linear time complexity because each
inventory record must be examined to identify all matching results.

The improvement comes from reducing the amount of work performed
during each search rather than reducing the number of records examined.

## Performance Benchmarking

I developed a benchmark to compare the implementations using datasets
ranging from 100 to 50,000 inventory records.

Warmup runs, repeated measurements, and median execution times were
used to reduce the influence of variability between individual runs.

### Benchmark Results

| Inventory Records | Approximate Search Speedup |
| ----------------: | -------------------------: |
|               100 |                       3.6x |
|             1,000 |                         6x |
|            10,000 |                        11x |
|            50,000 |                         5x |

The preprocessed implementation performed faster than the baseline
implementation at every tested inventory size.

The largest relative improvement occurred at 10,000 records, where
search execution was approximately 11 times faster.

These results represent measurements from the project benchmark rather
than a guarantee of performance across all devices or workloads.

## Testing

JUnit tests were developed to verify both implementations and evaluate
their behavior under different conditions.

Test coverage included:

- Case-insensitive matching
- Partial search queries
- Matching against item names and descriptions
- Empty search queries
- Null inventory lists and entries

The final test run completed successfully:

| Test Metric | Result |
| ----------- | -----: |
| Total tests |     17 |
| Failures    |      0 |
| Skipped     |      0 |

The optimized implementation was also integrated into the Android
application and tested against inventory data retrieved from the API.

## Performance Trade-Offs

Preprocessing inventory data introduces additional memory usage and
an initial index construction cost.

For applications performing frequent searches against relatively stable
datasets, this trade-off can be worthwhile. However, workloads involving
frequent inventory changes may require additional consideration because
the index must be rebuilt to reflect updated data.

## Conclusion

This project demonstrates that meaningful performance improvements do
not always require a change in algorithmic complexity.

Reducing redundant operations, evaluating resource requirements, and
measuring actual performance can provide practical improvements without
introducing unnecessary architectural complexity.

## Source Code

[View the project on GitHub](https://github.com/drnewkirk/CS499-Computer-Science-Capstone-Project)
