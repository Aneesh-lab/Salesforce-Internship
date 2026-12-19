
@IsTest
private class PaymentTriggerHandlerTest {

    // Helper method to create an Account
    private static Account createAccount() {
        Account acc = new Account(
            Name = 'Test Customer'
        );
        insert acc;
        return acc;
    }

    // Test 1: Single Payment and record lifecycle
    @IsTest
    static void testSinglePaymentAndLifecycle() {

        Account acc = createAccount();

        Payment__c paidPayment = new Payment__c(
            Customer_Account__c = acc.Id,
            Amount__c = 5000,
            Status__c = 'Paid'
        );

        Payment__c pendingPayment = new Payment__c(
            Customer_Account__c = acc.Id,
            Amount__c = 2000,
            Status__c = 'Pending'
        );

        Test.startTest();

        insert new List<Payment__c>{
            paidPayment,
            pendingPayment
        };

        Account result = [
            SELECT Total_Paid__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            5000,
            result.Total_Paid__c,
            'Only Paid payments should be included.'
        );

        // Change Pending payment to Paid
        pendingPayment.Status__c = 'Paid';
        update pendingPayment;

        result = [
            SELECT Total_Paid__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            7000,
            result.Total_Paid__c,
            'Updated Paid payment should be included.'
        );

        // Delete the first payment
        delete paidPayment;

        result = [
            SELECT Total_Paid__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            2000,
            result.Total_Paid__c,
            'Deleted payment should be excluded.'
        );

        // Restore the deleted payment
        undelete paidPayment;

        result = [
            SELECT Total_Paid__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            7000,
            result.Total_Paid__c,
            'Undeleted payment should be included again.'
        );

        Test.stopTest();
    }

    // Test 2: Bulk test with 200 Payment records
    @IsTest
    static void testBulkPayments() {

        Account acc = createAccount();

        List<Payment__c> payments = new List<Payment__c>();

        for (Integer i = 0; i < 200; i++) {

            Payment__c payment = new Payment__c(
                Customer_Account__c = acc.Id,
                Amount__c = 100,
                Status__c = (i < 100) ? 'Paid' : 'Pending'
            );

            payments.add(payment);
        }

        Test.startTest();

        insert payments;

        Test.stopTest();

        Account result = [
            SELECT Total_Paid__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            10000,
            result.Total_Paid__c,
            'Only 100 Paid payments should contribute to the total.'
        );

        System.assertEquals(
            200,
            [SELECT COUNT() FROM Payment__c
             WHERE Customer_Account__c = :acc.Id],
            'All 200 Payment records should be inserted.'
        );
    }

    // Test 3: Negative case - missing Customer Account
   
    // Test 3: Negative case - missing Customer Account
    @IsTest
    static void testPaymentWithoutAccount() {

        Payment__c payment = new Payment__c(
            Amount__c = 1500,
            Status__c = 'Paid'
        );

        Test.startTest();

        Database.SaveResult result = Database.insert(payment, false);

        Test.stopTest();

        System.assertEquals(
            false,
            result.isSuccess(),
            'Payment without a Customer Account should not be inserted.'
        );

        System.assert(
            result.getErrors()[0].getMessage().contains(
                'Please select a Customer Account'
            ),
            'The expected validation error should be displayed.'
        );
    }

}
