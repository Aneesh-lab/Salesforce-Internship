
trigger PaymentTrigger on Payment__c (
    before insert,
    before update,
    after insert,
    after update,
    after delete,
    after undelete
) {

    // Step 1: Validate Customer Account before saving Payment
    if (Trigger.isBefore) {
        PaymentTriggerHandler.validateAccount(Trigger.new);
    }

    // Step 2: Recalculate Account total after Payment changes
    if (Trigger.isAfter) {

        Set<Id> accountIds = new Set<Id>();

        if (Trigger.isInsert || Trigger.isUndelete) {
            for (Payment__c payment : Trigger.new) {
                if (payment.Customer_Account__c != null) {
                    accountIds.add(payment.Customer_Account__c);
                }
            }
        }
        else if (Trigger.isUpdate) {
            for (Payment__c payment : Trigger.new) {

                Payment__c oldPayment = Trigger.oldMap.get(payment.Id);

                if (payment.Customer_Account__c != null) {
                    accountIds.add(payment.Customer_Account__c);
                }

                if (oldPayment.Customer_Account__c != null) {
                    accountIds.add(oldPayment.Customer_Account__c);
                }
            }
        }
        else if (Trigger.isDelete) {
            for (Payment__c payment : Trigger.old) {
                if (payment.Customer_Account__c != null) {
                    accountIds.add(payment.Customer_Account__c);
                }
            }
        }

        PaymentTriggerHandler.recalculateTotalPaid(accountIds);
    }
}
