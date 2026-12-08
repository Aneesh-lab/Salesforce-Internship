
// OBJECTIVE 7 - UPDATE RECORD

// Find the existing Account
List<Account> accounts = [
    SELECT Id, Name
    FROM Account
    WHERE Name = 'Week2 Apex Demo Account - Aneesh'
];

// Check whether the record exists
if (!accounts.isEmpty()) {

    Account acc = accounts[0];

    // Update Account Name
    acc.Name = 'Week2 Apex Updated - Aneesh';

    // Save changes in Salesforce
    update acc;

    System.debug('Account updated successfully!');
    System.debug('Updated Account Name: ' + acc.Name);
    System.debug('Account ID: ' + acc.Id);

} else {
    System.debug('Account not found. Nothing to update.');
}
