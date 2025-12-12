namespace com.ecommerce;
// Parent Entity - Customer can exist independently
entity Customer {
    key ID              : Integer;
    name                : String(100);
    email               : String(100);
    phone               : String(20);
  
    orders              : Composition of many Order on orders.customer = $self; //1:n
}

// Child Entity (Composition) - Order cannot exist without Customer
entity Order {
    key OrderID         : Integer;
    orderNumber         : String(20);
    orderDate           : Date;
    status              : String(20); 
    totalAmount         : Decimal(15,2);
  
    customer            : Association to Customer; //n:1
    // If Order is deleted, all OrderItems are deleted too
    items               : Composition of many OrderItem on items.order = $self; //1:n
    deliveryAddress     : Association to Address; //1:1
    
}

// Child Entity - OrderItem cannot exist without Order
entity OrderItem {
    key ItemID              : Integer;
    order               : Association to Order;
    productName         : String(200);
    quantity            : Integer;
    unitPrice           : Decimal(10,2);
    lineTotal           : Decimal(15,2);
}

// Independent Entity 
entity Address {
    key addressID       : Integer;
    street              : String(200);
    city                : String(100);
    state               : String(50);
    zipCode             : String(10);
    country             : String(50);
}