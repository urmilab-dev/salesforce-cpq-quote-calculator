public with sharing class QuoteCalculatorService {

    private static final Decimal MAX_AUTO_APPROVE_DISCOUNT = 10.0;
    private static final Decimal MAX_MANAGER_DISCOUNT = 25.0;
    private static final Decimal MAX_DIRECTOR_DISCOUNT = 40.0;

    public class QuoteLineItem {
        @AuraEnabled public String productName;
        @AuraEnabled public Decimal unitPrice;
        @AuraEnabled public Integer quantity;
        @AuraEnabled public Decimal discountPercent;
        @AuraEnabled public Decimal totalPrice;
        @AuraEnabled public String approvalRequired;
    }

    public class QuoteResult {
        @AuraEnabled public List<QuoteLineItem> lineItems;
        @AuraEnabled public Decimal subtotal;
        @AuraEnabled public Decimal totalDiscount;
        @AuraEnabled public Decimal finalTotal;
        @AuraEnabled public String approvalStatus;
        @AuraEnabled public String approvalLevel;
    }

    @AuraEnabled(cacheable=false)
    public static QuoteResult calculateQuote(List<Map<String, Object>> items) {

        QuoteResult result = new QuoteResult();
        result.lineItems = new List<QuoteLineItem>();
        result.subtotal = 0;
        result.totalDiscount = 0;

        Decimal maxDiscount = 0;

        for (Map<String, Object> item : items) {
            QuoteLineItem lineItem = new QuoteLineItem();
            lineItem.productName = (String) item.get('productName');
            lineItem.unitPrice = Decimal.valueOf(String.valueOf(item.get('unitPrice')));
            lineItem.quantity = Integer.valueOf(item.get('quantity'));
            lineItem.discountPercent = Decimal.valueOf(String.valueOf(item.get('discountPercent')));

            Decimal grossTotal = lineItem.unitPrice * lineItem.quantity;
            Decimal discountAmount = grossTotal * (lineItem.discountPercent / 100);
            lineItem.totalPrice = grossTotal - discountAmount;

            if (lineItem.discountPercent <= MAX_AUTO_APPROVE_DISCOUNT) {
                lineItem.approvalRequired = 'None';
            } else if (lineItem.discountPercent <= MAX_MANAGER_DISCOUNT) {
                lineItem.approvalRequired = 'Manager';
            } else if (lineItem.discountPercent <= MAX_DIRECTOR_DISCOUNT) {
                lineItem.approvalRequired = 'Director';
            } else {
                lineItem.approvalRequired = 'VP Required';
            }

            result.subtotal += grossTotal;
            result.totalDiscount += discountAmount;
            result.lineItems.add(lineItem);

            if (lineItem.discountPercent > maxDiscount) {
                maxDiscount = lineItem.discountPercent;
            }
        }

        result.finalTotal = result.subtotal - result.totalDiscount;

        if (maxDiscount <= MAX_AUTO_APPROVE_DISCOUNT) {
            result.approvalStatus = 'Auto Approved';
            result.approvalLevel = 'None';
        } else if (maxDiscount <= MAX_MANAGER_DISCOUNT) {
            result.approvalStatus = 'Pending Approval';
            result.approvalLevel = 'Manager';
        } else if (maxDiscount <= MAX_DIRECTOR_DISCOUNT) {
            result.approvalStatus = 'Pending Approval';
            result.approvalLevel = 'Director';
        } else {
            result.approvalStatus = 'Pending Approval';
            result.approvalLevel = 'VP';
        }

        return result;
    }
}
