
// OBJECTIVE 11 - AFTER BULKIFICATION
// SOQL Query Outside a Loop

// Create a unique name for this execution
String runTag = String.valueOf(DateTime.now().getTime());

// Create three demo Accounts
List<Account> accountsToInsert = new List<Account>();

for (Integer i = 1; i <= 3; i++) {
    Account acc = new Account();
    acc.Name = 'After Bulkification ' + runTag + ' ' + i;
    accountsToInsert.add(acc);
}

// Insert all three Accounts
insert accountsToInsert;

// Store Account IDs in a Set
Set<Id> accountIds = new Set<Id>();

for (Account acc : accountsToInsert) {
    accountIds.add(acc.Id);
}

// Count SOQL queries before the query
Integer queriesBefore = Limits.getQueries();

// One SOQL query outside the loop
List<Contact> contacts = [
    SELECT Id, LastName, AccountId
    FROM Contact
    WHERE AccountId IN :accountIds
];

System.debug('Total Contacts Found: ' + contacts.size());

// Calculate queries consumed
Integer queriesAfter = Limits.getQueries();

System.debug('===== AFTER BULKIFICATION =====');
System.debug('Queries Before Query: ' + queriesBefore);
System.debug('Queries After Query: ' + queriesAfter);
System.debug('Queries Consumed: ' + (queriesAfter - queriesBefore));

// Clean up demo Accounts
delete accountsToInsert;
