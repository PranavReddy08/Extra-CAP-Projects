namespace com.mm.materials;



entity ManufacturedMaterial {
    key MaterialID          : String(20);
    MaterialName            : String(100);
    MaterialType            : String(10);
    UoM                     : String(3);
    rawMaterials            : Composition of many RawMaterial on rawMaterials.header = $self; //1:n with Raw materials
}

entity RawMaterial {
    key RawMatID            : String(20);
    RawMatName              : String(100);
    UoM                     : String(3);
    QuantityRequired        : Decimal(13,3);
    header                  : Association to ManufacturedMaterial; //n:1 with ManufacturedMaterial
    vendor             : Composition of  one Vendor on vendor.rawMaterial =$self; //1:1 with Vendor
}

entity Vendor {
    key VendorID            : String(10);
    rawMaterial             : Association to RawMaterial;// tightly coupled with raw materials
    VendorName              : String(100);
    Rating                  : Integer;
}