using com.mm.materials from '../db/schema';

service MyService {
 entity ManufacturedMaterial as projection on materials.ManufacturedMaterial;
 entity RawMaterial as projection on materials.RawMaterial;
 entity Vendor as projection on materials.Vendor;
    
}