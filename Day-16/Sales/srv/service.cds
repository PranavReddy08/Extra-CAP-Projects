
using Z301617_BTP_ODATA_SRV from './external/Z301617_BTP_ODATA_SRV.cds';

service Z301617_BTP_ODATA_SRVSampleService {
    @readonly
    entity z301617_EKKOTABLESet as projection on Z301617_BTP_ODATA_SRV.z301617_EKKOTABLESet
    {        key Mandt, key Ebeln, Bukrs, Ekorg, Statu     }    
;
}
service NorthwindService {

    @readonly
    entity Products {
        key ProductID    : Integer;
        ProductName      : String;
        UnitPrice        : Decimal(10,2);
        QuantityPerUnit  : String;
    }

    @readonly
    entity Categories {
        key CategoryID   : Integer;
        CategoryName     : String;
        Description      : String;
    }
}