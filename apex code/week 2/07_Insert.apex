
 // Create a new Account record
Account acc = new Account();

acc.Name = 'Week2 Apex Demo Account - Aneesh';

// Insert the record into Salesforce
insert acc;

// Display confirmation and record ID
System.debug('Account Created Successfully!');
System.debug('Account Name: ' + acc.Name);
System.debug('Account ID: ' + acc.Id);
