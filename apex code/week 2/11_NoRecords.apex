
// OBJECTIVE 8 - HANDLE NO RECORDS

// Search for an Account that does not exist
List<Account> accounts = [
    SELECT Id, Name
    FROM Account
    WHERE Name = 'ThisAccountDoesNotExist12345'
];

// Check whether the query returned any records
if (accounts.isEmpty()) {
    System.debug('No records found!');
} else {
    for (Account acc : accounts) {
        System.debug('Account Name: ' + acc.Name);
        System.debug('Account ID: ' + acc.Id);
    }
}
