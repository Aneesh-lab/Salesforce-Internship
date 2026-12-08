
// OBJECTIVE 7 - DELETE RECORD

// Find the updated Account
List<Account> accounts = [
    SELECT Id, Name
    FROM Account
    WHERE Name = 'Week2 Apex Updated - Aneesh'
];

// Check whether the record exists
if (!accounts.isEmpty()) {

    Account acc = accounts[0];

    // Delete the Account
    delete acc;

    System.debug('Account deleted successfully!');
    System.debug('Deleted Account Name: ' + acc.Name);
    System.debug('Deleted Account ID: ' + acc.Id);

} else {
    System.debug('Account not found. Nothing to delete.');
}
