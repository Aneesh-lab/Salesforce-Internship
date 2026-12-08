
// Retrieve Account records using SOQL
List<Account> accounts = [
    SELECT Id, Name
    FROM Account
    WHERE Name = 'Week2 Apex Demo Account - Aneesh'
];

// Display the retrieved records
for (Account acc : accounts) {
    System.debug('Account Name: ' + acc.Name);
    System.debug('Account ID: ' + acc.Id);
}
