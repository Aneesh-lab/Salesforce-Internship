
# Salesforce Apex Fundamentals - Week 1 & Week 2

## Project Overview

This repository contains my Salesforce Apex internship assignments for Week 1 and Week 2.

The project focuses on learning Apex programming fundamentals, executing anonymous Apex, working with Salesforce records using SOQL and DML, understanding Governor Limits, and writing bulkified Apex code.

## Objectives

The main objectives completed in this project are:

- Understand Apex variables and data types.
- Work with List, Set, and Map collections.
- Implement loops and conditional statements.
- Create and execute Apex methods.
- Retrieve records using SOQL.
- Perform Insert, Update, and Delete operations using DML.
- Handle queries that return no records.
- Understand Salesforce Governor Limits.
- Compare non-bulkified and bulkified Apex code.
- Identify situations where Salesforce configuration is better than Apex.

## Technologies and Tools

- Salesforce Developer Edition
- Apex Programming Language
- SOQL (Salesforce Object Query Language)
- Salesforce Developer Console / Web Console
- Visual Studio Code
- GitHub

## Repository Structure

```text
Salesforce-Week1-Week2/
│
├── scripts/
│   └── apex/
│       ├── 01_HelloSalesforce.apex
│       ├── 02_Variables.apex
│       ├── 03_Collections.apex
│       ├── 04_Loops.apex
│       ├── 05_Conditions.apex
│       ├── 06_MethodCall.apex
│       ├── 07_Insert.apex
│       ├── 08_SOQL_Query.apex
│       ├── 09_Update.apex
│       ├── 10_Delete.apex
│       ├── 11_NoRecords.apex
│       ├── 12_GovernorLimits.apex
│       ├── 13_BeforeBulkification.apex
│       └── 14_AfterBulkification.apex
│
├── force-app/
│   └── main/default/classes/
│       └── Week1ApexBasics.cls
│
├── documentation/
│   ├── Governor_Limits.md
│   ├── Bulkification_Comparison.md
│   └── Configuration_vs_Apex.md
│
├── screenshots/
│   ├── Week1/
│   └── Week2/
│
└── README.md
```

## Week 1 - Apex Fundamentals

During Week 1, I practised:

1. Executing my first Apex program.
2. Understanding variables and data types.
3. Working with List, Set, and Map.
4. Implementing different types of loops.
5. Using conditional statements.
6. Creating and calling a method with parameters and a return value.

## Week 2 - Salesforce Records and Apex Best Practices

During Week 2, I practised:

1. Inserting Account records using DML.
2. Retrieving records using SOQL.
3. Updating existing Account records.
4. Deleting Account records.
5. Handling queries that return no records.
6. Understanding Governor Limits.
7. Comparing SOQL queries inside and outside loops.
8. Understanding why bulkification is important.
9. Identifying requirements that can be solved using Salesforce configuration instead of Apex.

## Governor Limits

Salesforce enforces Governor Limits because it operates on a shared, multi-tenant platform.

These limits help ensure fair resource usage and prevent inefficient Apex code from affecting other organizations.

The project includes an Apex practical that checks SOQL, DML, and CPU usage through the Salesforce Limits class.

## Bulkification

The project includes two practical examples:

- Before Bulkification: Executes a SOQL query inside a loop.
- After Bulkification: Uses a single SOQL query outside the loop with a Set of Account IDs.

This demonstrates how bulkification reduces SOQL query consumption and makes Apex code more efficient.

## Documentation

Additional explanations are available in the documentation folder:

- Governor_Limits.md
- Bulkification_Comparison.md
- Configuration_vs_Apex.md

## Screenshots

The screenshots folder contains execution evidence for Week 1 and Week 2 practicals.

## Learning Outcome

Through these assignments, I gained practical experience with Apex fundamentals, SOQL, DML operations, Governor Limits, and bulkification.

I also learned the importance of choosing declarative Salesforce tools when custom Apex code is unnecessary.

---

**Project:** Salesforce Apex Fundamentals - Week 1 & Week 2  
**Platform:** Salesforce Developer Edition
