using { com.mm.purchasing as po } from '../db/schema';

service PurchaseService {

    @odata.draft.enabled:true
    entity PurchaseOrders as projection on po.PurchaseOrder;

    entity PurchaseOrderItems as projection on po.PurchaseOrderItem;

}
