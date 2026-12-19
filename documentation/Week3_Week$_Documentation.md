. Project Overview
The objective of this assignment was to automate the calculation of the
total amount paid by a customer using related Payment records in
Salesforce.

The solution uses a custom Payment__c object and the standard
Account object. Each Payment can be associated with an Account through
the Customer_Account__c Lookup field. The Account object contains a
currency field named Total_Paid__c, which stores the total value of
related Payments whose status is Paid.

For example, if an Account has two Paid Payments of 5,000 and 3,000, and
one Pending Payment of 2,000, the Account's Total_Paid__c value should
be 8,000.
2. Salesforce Objects and Fields
Payment object (Payment__c)
The custom Payment object includes the following fields used by the
solution:
- Amount__c --- stores the payment amount.
- Status__c --- identifies whether the payment is Pending or
  Paid.
- Customer_Account__c --- Lookup relationship to the Account object.
- Payment_Date__c --- stores the payment date.
- Payment_Method__c --- stores the payment method.
Account object
- Total_Paid__c --- Currency field that stores the total amount of
  related Paid Payments.
3. Declarative Approach Attempted
Before writing Apex, I attempted to create a Roll-Up Summary field on
the Account object to calculate the sum of Payment amounts.

During the setup process, Payment__c was not available in the
Summarized Object dropdown. The relationship between Payment__c and
Account is a Lookup relationship. Salesforce Roll-Up Summary fields
require a Master-Detail relationship between the parent and child
objects.

Therefore, the Roll-Up Summary approach could not be used directly for
this requirement with the existing Lookup relationship. The attempted
setup and limitation were recorded in a screenshot.
4. Apex Solution
The solution uses an Apex trigger and a separate handler class.
4.1 PaymentTrigger
PaymentTrigger runs on the Payment__c object for these events:
- Before insert
- Before update
- After insert
- After update
- After delete
- After undelete
For before-insert and before-update operations, the trigger calls the
handler's validation method. For after operations, it collects the
affected Account IDs and calls the recalculation method.

When a Payment is updated and its Account changes, the trigger includes
both the old Account and the new Account so that both totals can be
recalculated.
4.2 PaymentTriggerHandler
The handler contains two methods:

validateAccount(List<Payment__c> payments)

This method checks the Payment records before they are saved. If
Customer_Account__c is blank, it calls addError() with the message:
Please select a Customer Account for this Payment.

This gives the user a clear validation message and prevents a Payment
without a Customer Account from being saved.

recalculateTotalPaid(Set<Id> accountIds)

This method recalculates the total for the affected Accounts. It:
1. Returns immediately if the supplied Account ID set is empty.
2. Initializes the total for each affected Account to zero.
3. Uses an aggregate SOQL query with SUM(Amount__c) to calculate
   totals for Payments whose status is Paid.
4. Retrieves the affected Account records.
5. Updates Total_Paid__c only when the calculated value differs from
   the existing value.
Pending Payments are excluded. If an Account has no Paid Payments, its
calculated total is zero.
5. Apex Testing
The test class is PaymentTriggerHandlerTest. It creates its own test
data and contains three test methods.
Test 1: testSinglePaymentAndLifecycle
This test checks the payment calculation and record lifecycle. It
verifies that only Paid amounts are included, that changing a Pending
Payment to Paid changes the Account total, that deleting a Payment
reduces the total, and that undeleting it restores the amount.
Test 2: testBulkPayments
This test inserts 200 Payment records for one Account: 100 Paid Payments
of 100 each and 100 Pending Payments of 100 each.

Expected Account total:

100 × 100 = 10,000

The test also verifies that all 200 Payment records were inserted.
Test 3: testPaymentWithoutAccount
This negative test attempts to insert a Paid Payment without setting
Customer_Account__c. It uses Database.insert(payment, false) to
capture the save result and verifies that the record is rejected with
the expected validation message.
6. Test Results and Code Coverage
All three test methods passed in the Salesforce Developer Org.

  Component                   Final code coverage
  PaymentTriggerHandler                     96%
PaymentTrigger                           100%

Both components exceed the assignment's required 75% code coverage.
Screenshots of the final test execution and coverage results are
included in the repository's screenshots/week 3 & 4/ folder.
7. Current Scope and Limitations
The current implementation calculates the Account total from related
Payment records with status Paid. It does not include Pending
Payments.

The implementation does not currently validate whether Amount__c is
zero or negative. It also does not implement payment processing,
refunds, currency conversion, or external payment-gateway integration.
These features are outside the scope of this assignment and would
require additional business rules and testing.

The validation added in this assignment requires every Payment to have a
Customer Account. If the business later needs to allow unlinked
Payments, that validation rule would need to be changed.
8. Conclusion
This assignment demonstrates how an Apex trigger and handler class can
automate a calculation across related Salesforce records when the
existing Lookup relationship prevents the required Roll-Up Summary field
from being created.

The solution recalculates Account totals after Payment record changes,
validates the Account relationship before saving, and is supported by
tests for lifecycle operations, bulk insertion, and missing
related-record validation. All three tests passed, with final code
coverage of 96% for the handler and 100% for the trigger.