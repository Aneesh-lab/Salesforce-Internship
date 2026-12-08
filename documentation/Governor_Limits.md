
# Salesforce Governor Limits

## Introduction

Salesforce is a cloud-based, multi-tenant platform. Multiple organizations share Salesforce infrastructure and resources.

To ensure that one organization's Apex code does not consume excessive resources and affect other organizations, Salesforce enforces Governor Limits.

## Why Governor Limits Exist

1. To manage shared system resources.
2. To prevent inefficient code from consuming excessive CPU and memory.
3. To maintain platform performance and stability.
4. To ensure fair resource usage among different organizations.

## Important Synchronous Apex Limits

| Resource | Limit |
|---|---:|
| SOQL Queries | 100 |
| SOQL Query Rows | 50,000 |
| DML Statements | 150 |
| DML Rows | 10,000 |
| CPU Time | 10,000 milliseconds |

Note: These are common synchronous Apex transaction limits. Some limits differ for asynchronous Apex.

## Checking Limits Using Apex

I used the Salesforce Limits class to check resource consumption.

Examples:

- Limits.getQueries()
- Limits.getLimitQueries()
- Limits.getDmlStatements()
- Limits.getLimitDmlStatements()
- Limits.getCpuTime()
- Limits.getLimitCpuTime()

## Conclusion

Governor Limits encourage developers to write efficient and optimized Apex code. Understanding these limits helps prevent runtime exceptions and improves application performance.
