
# When Apex Is the Wrong Choice

## Introduction

Apex is a powerful programming language used to implement custom business logic in Salesforce.

However, not every requirement needs custom code. Salesforce provides declarative tools that allow administrators to configure automation without writing Apex.

Using configuration whenever possible reduces code complexity and maintenance.

## Three Requirements That Can Be Solved Using Configuration

### 1. Making a Field Mandatory

Requirement: A particular field must always contain a value before a record can be saved.

Configuration Solution: Use a Required Field setting or a Validation Rule.

Apex is unnecessary for this simple requirement.

### 2. Automatically Updating a Field

Requirement: When an Account's rating changes, another field should automatically receive a particular value.

Configuration Solution: Use Salesforce Flow.

A record-triggered Flow can perform this automation without custom Apex code.

### 3. Automatically Assigning Cases

Requirement: Incoming support cases should be assigned to the appropriate support team.

Configuration Solution: Use Case Assignment Rules and Queues.

These Salesforce features can route cases based on predefined conditions.

## When Should We Use Apex?

Apex is appropriate when requirements involve complex business logic, advanced processing, custom integrations, or functionality that cannot be reasonably achieved using standard Salesforce configuration.

## Conclusion

A good Salesforce developer should understand both declarative tools and Apex. Configuration should be preferred when it can solve the requirement effectively. Apex should be used when custom code is genuinely necessary.
