
// OBJECTIVE 11 - BEFORE BULKIFICATION
// SOQL Query Inside a Loop

// Create a unique name for this execution
String runTag = String.valueOf(DateTime.now().getTime());

// Create three demo Accounts
List<Account> accountsToInsert = new List<Account>();

for (Integer i = 1; i <= 3; i++) {
    Account acc = new Account();
    acc.Name = 'Before Bulkification ' + runTag + ' ' + i;
    accountsToInsert.add(acc);
}

// Insert all three Accounts
insert accountsToInsert;

// Count SOQL queries before the loop
Integer queriesBefore = Limits.getQueries();

// SOQL query inside the loop
for (Account acc : accountsToInsert) {

    List<Contact> contacts = [
        SELECT Id, LastName
        FROM Contact
        WHERE AccountId = :acc.Id
    ];

    System.debug('Account: ' + acc.Name);
    System.debug('Contacts Found: ' + contacts.size());
}

// Calculate queries consumed
Integer queriesAfter = Limits.getQueries();

System.debug('===== BEFORE BULKIFICATION =====');
System.debug('Queries Before Loop: ' + queriesBefore);
System.debug('Queries After Loop: ' + queriesAfter);
System.debug('Queries Consumed: ' + (queriesAfter - queriesBefore));

// Clean up demo Accounts
delete accountsToInsert;
