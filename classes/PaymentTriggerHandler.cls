
public class PaymentTriggerHandler {

    // Recalculate total Paid amount for related Accounts
    public static void recalculateTotalPaid(Set<Id> accountIds) {

        if (accountIds == null || accountIds.isEmpty()) {
            return;
        }

        // Store total Paid amount for each Account
        Map<Id, Decimal> totalPaidMap = new Map<Id, Decimal>();

        // Initialize all Accounts with zero
        for (Id accountId : accountIds) {
            totalPaidMap.put(accountId, 0);
        }

        // Calculate total amount of Paid Payments
        for (AggregateResult result : [
            SELECT Customer_Account__c accountId,
                   SUM(Amount__c) totalAmount
            FROM Payment__c
            WHERE Customer_Account__c IN :accountIds
            AND Status__c = 'Paid'
            GROUP BY Customer_Account__c
        ]) {
            Id accountId = (Id) result.get('accountId');
            Decimal amount = (Decimal) result.get('totalAmount');

            totalPaidMap.put(accountId, amount);
        }

        // Prepare Account records for updating
        List<Account> accountsToUpdate = new List<Account>();

        for (Account acc : [
            SELECT Id, Total_Paid__c
            FROM Account
            WHERE Id IN :accountIds
        ]) {
            Decimal newTotal = totalPaidMap.get(acc.Id);

            if (acc.Total_Paid__c != newTotal) {
                acc.Total_Paid__c = newTotal;
                accountsToUpdate.add(acc);
            }
        }

        // Update Accounts
        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }

    // Validate that every Payment has a Customer Account
    public static void validateAccount(List<Payment__c> payments) {

        for (Payment__c payment : payments) {
            if (payment.Customer_Account__c == null) {
                payment.addError(
                    'Please select a Customer Account for this Payment.'
                );
            }
        }
    }
}
