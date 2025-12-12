using com.ecommerce from '../db/schema';
service MyService {
    entity Customer as projection on ecommerce.Customer;
    entity Orders as projection on ecommerce.Order;
    entity OrderItems as projection on ecommerce.OrderItem; 
    entity Address as projection on ecommerce.Address;
}