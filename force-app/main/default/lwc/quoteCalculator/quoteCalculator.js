import { LightningElement, track } from 'lwc';
import calculateQuote from '@salesforce/apex/QuoteCalculatorService.calculateQuote';

export default class QuoteCalculator extends LightningElement {

    @track lineItems = [
        { id: 1, productName: '', unitPrice: 0, quantity: 1, discountPercent: 0 }
    ];

    @track quoteResult = null;
    nextId = 2;

    addLineItem() {
        this.lineItems = [
            ...this.lineItems,
            { id: this.nextId++, productName: '', unitPrice: 0, quantity: 1, discountPercent: 0 }
        ];
    }

    removeLineItem(event) {
        const index = parseInt(event.target.dataset.index);
        this.lineItems = this.lineItems.filter((item, i) => i !== index);
    }

    handleLineItemChange(event) {
        const index = parseInt(event.target.dataset.index);
        const field = event.target.dataset.field;
        const value = event.target.value;

        this.lineItems = this.lineItems.map((item, i) => {
            if (i === index) {
                return { ...item, [field]: value };
            }
            return item;
        });
    }

    calculateQuote() {
        const items = this.lineItems.map(item => ({
            productName: item.productName,
            unitPrice: parseFloat(item.unitPrice) || 0,
            quantity: parseInt(item.quantity) || 1,
            discountPercent: parseFloat(item.discountPercent) || 0
        }));

        calculateQuote({ items: items })
            .then(result => {
                this.quoteResult = result;
            })
            .catch(error => {
                console.error('Error calculating quote:', error);
            });
    }
}
