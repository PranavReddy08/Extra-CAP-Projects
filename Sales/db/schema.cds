namespace demo;

entity salesHeader{
    Key ID: Integer;
    CustomerName: String(100);
    OrderDate: Date;
    TotalAmount: Decimal(15,2);
    item: Composition of many salesItem on item.salesheader= $self;
}

entity salesItem{
    salesheader: Association to one salesHeader;
    Key ItemID: Integer;
    ProductName: String(100);
    Quantity: Decimal(15,2);
    Price: Decimal(15,2);
    Total: Decimal(15,2);
}