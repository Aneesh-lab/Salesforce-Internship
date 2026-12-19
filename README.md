# Salesforce Internship

## Overview

This repository contains my practical work, assignments, Apex code, documentation, and screenshots completed during my Salesforce Internship.

The purpose of this repository is to document my learning journey and practical implementation of Salesforce concepts, including Salesforce development, Apex programming, custom objects, relationships, triggers, and testing.

## Repository Structure

```text
Salesforce Internship/
│
├── apex code/
│   ├── week 1/
│   ├── week 2/
│   └── week 3 & 4/
│       ├── classes/
│       └── triggers/
│
├── documentation/
│   ├── week 1/
│   ├── week 2/
│   └── week 3 & 4/
│
├── screenshots/
│   ├── week 1/
│   ├── week 2/
│   └── week 3 & 4/
│
├── .gitattributes
└── README.md
```

## Weekly Progress

### Week 1 – Introduction to Salesforce and Apex

- Introduction to Salesforce Developer Edition.
- Understanding the Salesforce development environment.
- Getting started with Apex programming.
- Basic Apex execution and practice.

### Week 2 – Apex Programming

- Continued practice with Apex programming.
- Working with Apex concepts and exercises.
- Documenting practical implementations and learning outcomes.

### Week 3–4 – Salesforce Payment Automation

**Project Objective:**

Automate the calculation of the total amount paid by a customer using related Payment records.

**Implementation:**

- Created a custom `Payment__c` object.
- Established a Lookup relationship between Payment and Account.
- Created a `Total_Paid__c` field on Account.
- Attempted a declarative Roll-Up Summary solution and documented its Lookup relationship limitation.
- Implemented an Apex Trigger to handle insert, update, delete, and undelete operations.
- Created a separate Apex Handler class for business logic.
- Added validation to prevent Payments without a related Customer Account.
- Developed an Apex test class covering single-record operations, bulk records, and negative testing.

**Testing Results:**

| Component | Code Coverage |
|---|---:|
| PaymentTriggerHandler | 96% |
| PaymentTrigger | 100% |

All three Apex test methods passed successfully.

## Technologies and Tools

- Salesforce Developer Edition
- Apex Programming Language
- SOQL (Salesforce Object Query Language)
- Salesforce Objects and Relationships
- Apex Triggers and Handler Classes
- Apex Unit Testing
- Visual Studio Code
- Git and GitHub

## Repository Contents

- **Apex Code:** Source code and metadata files for weekly assignments.
- **Documentation:** Written explanations, implementation details, and assignment reports.
- **Screenshots:** Evidence of Salesforce configuration, execution, testing, and code coverage.

## Purpose of This Repository

This repository serves as a record of my Salesforce Internship assignments and practical learning. It demonstrates my understanding of Salesforce development concepts through hands-on implementation and documentation.

