namespace com.mm.purchasing;

using { cuid, managed } from '@sap/cds/common';

entity Vendor : cuid, managed {
    key Vendor         : String(10);
    VendorName         : String(120);
    City               : String(40);
    Country            : String(3);
    PhoneNumber        : String(20);
    Email              : String(80);
}

entity PurchaseOrder : cuid, managed {

    key PONumber          : String(10);
    POType                : String(4);

    Vendor                : Association to Vendor;
    VendorName            : String(120);

    PODate                : Date;
    CreatedByUser         : String(12);

    CompanyCode           : String(4);
    PurchasingOrg         : String(4);
    PurchasingGroup       : String(3);

    DocumentCurrency      : String(5);
    TotalNetAmount        : Decimal(15,2);

    Items                 : Composition of many PurchaseOrderItem
                            on Items.POHeader = $self;
}

entity PurchaseOrderItem : cuid, managed {

    POHeader              : Association to PurchaseOrder;

    key ItemNumber        : Integer;
    Material              : String(40);
    MaterialDescription   : String(200);

    Plant                 : String(4);
    StorageLocation       : String(4);

    Quantity              : Decimal(13,3);
    OrderUnit             : String(3);
    NetPrice              : Decimal(15,2);
    NetAmount             : Decimal(15,2);

    DeliveryDate          : Date;

    AccountAssignmentCat  : String(2);
    CostCenter            : String(10);

    ItemCategory          : String(1);
}
