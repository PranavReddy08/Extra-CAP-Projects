using { com.mm.purchasing as po } from '../db/schema';

service PurchaseService @(requires :'authenticated-user'){

    entity PurchaseOrders as projection on po.PurchaseOrder{*};

    entity PurchaseOrderItems as projection on po.PurchaseOrderItem;

}
