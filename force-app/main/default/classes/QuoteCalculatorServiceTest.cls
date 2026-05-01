@isTest
private class QuoteCalculatorServiceTest {

    @isTest
    static void testAutoApprovedQuote() {
        List<Map<String, Object>> items = new List<Map<String, Object>>();
        Map<String, Object> item = new Map<String, Object>();
        item.put('productName', 'Enterprise License');
        item.put('unitPrice', 1000);
        item.put('quantity', 10);
        item.put('discountPercent', 5);
        items.add(item);

        Test.startTest();
        QuoteCalculatorService.QuoteResult result = QuoteCalculatorService.calculateQuote(items);
        Test.stopTest();

        System.assertEquals('Auto Approved', result.approvalStatus, 'Should be auto approved');
        System.assertEquals(9500, result.finalTotal, 'Final total should be 9500');
    }

    @isTest
    static void testManagerApprovalRequired() {
        List<Map<String, Object>> items = new List<Map<String, Object>>();
        Map<String, Object> item = new Map<String, Object>();
        item.put('productName', 'Premium Support');
        item.put('unitPrice', 5000);
        item.put('quantity', 2);
        item.put('discountPercent', 20);
        items.add(item);

        Test.startTest();
        QuoteCalculatorService.QuoteResult result = QuoteCalculatorService.calculateQuote(items);
        Test.stopTest();

        System.assertEquals('Pending Approval', result.approvalStatus, 'Should need approval');
        System.assertEquals('Manager', result.approvalLevel, 'Manager should approve');
    }

    @isTest
    static void testDirectorApprovalRequired() {
        List<Map<String, Object>> items = new List<Map<String, Object>>();
        Map<String, Object> item = new Map<String, Object>();
        item.put('productName', 'Custom Implementation');
        item.put('unitPrice', 50000);
        item.put('quantity', 1);
        item.put('discountPercent', 35);
        items.add(item);

        Test.startTest();
        QuoteCalculatorService.QuoteResult result = QuoteCalculatorService.calculateQuote(items);
        Test.stopTest();

        System.assertEquals('Director', result.approvalLevel, 'Director should approve');
    }

    @isTest
    static void testMultipleLineItems() {
        List<Map<String, Object>> items = new List<Map<String, Object>>();

        Map<String, Object> item1 = new Map<String, Object>();
        item1.put('productName', 'Product A');
        item1.put('unitPrice', 1000);
        item1.put('quantity', 5);
        item1.put('discountPercent', 5);
        items.add(item1);

        Map<String, Object> item2 = new Map<String, Object>();
        item2.put('productName', 'Product B');
        item2.put('unitPrice', 2000);
        item2.put('quantity', 3);
        item2.put('discountPercent', 10);
        items.add(item2);

        Test.startTest();
        QuoteCalculatorService.QuoteResult result = QuoteCalculatorService.calculateQuote(items);
        Test.stopTest();

        System.assertEquals(2, result.lineItems.size(), 'Should have 2 line items');
        System.assertNotEquals(null, result.finalTotal, 'Final total should not be null');
    }
}
