using demo from '../db/schema';

service MyService @(require:'authenticated-user') {
    entity salesHeader as projection on demo.salesHeader;
    entity salesItem as projection on demo.salesItem;
}