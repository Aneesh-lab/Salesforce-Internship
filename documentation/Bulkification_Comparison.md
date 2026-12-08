
# Apex Bulkification Comparison

## Introduction

Bulkification is the practice of writing Apex code that can process multiple records efficiently.

It is important because Salesforce processes records in bulk, and Apex has governor limits.

## Before Bulkification

In the first example, a SOQL query was written inside a for loop.

The loop processed three Account records and executed one Contact query for each Account.

This resulted in three SOQL queries consumed by the loop.

## After Bulkification

In the second example, Account IDs were stored in a Set.

A single SOQL query was written outside the loop using the IN operator.

This retrieved related Contact records for all three Accounts using one query.

## Comparison

| Feature | Before | After |
|---|---|---|
| SOQL inside loop | Yes | No |
| Accounts processed | 3 | 3 |
| Queries consumed by experiment | 3 | 1 |
| Efficient approach | No | Yes |

## Why Bulkification Matters

If a loop processes a large number of records and executes a query during every iteration, the code may exceed the SOQL query limit.

Moving the query outside the loop and using collections helps reduce the number of queries.

## Conclusion

Bulkification makes Apex code more scalable, efficient and reliable. Developers should avoid SOQL and DML operations inside loops whenever possible.
