using { com.mm.purchasing } from '../db/schema';
@path :'/vendor'
service VendorService {
  entity Vendors as projection on purchasing.Vendor;
}