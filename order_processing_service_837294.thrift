// Order Processing Thrift Service Definition

namespace java com.example.order
namespace cpp order_service
namespace py order_service

// Order status enumeration
enum OrderStatus {
    PENDING = 0,
    CONFIRMED = 1,
    PROCESSING = 2,
    SHIPPED = 3,
    DELIVERED = 4,
    CANCELLED = 5
}

// Product structure
struct Product {
    1: i64 id,
    2: string name,
    3: double price,
    4: i32 quantity
}

// Address structure
struct Address {
    1: string street,
    2: string city,
    3: string state,
    4: string zipCode,
    5: string country
}

// Order item structure
struct OrderItem {
    1: Product product,
    2: i32 quantity
}

// Order structure
struct Order {
    1: i64 id,
    2: list<OrderItem> items,
    3: Address shippingAddress,
    4: double totalAmount,
    5: OrderStatus status,
    6: string userId,
    7: i64 createdAt,
    8: i64 updatedAt
}

// Exception for order-related errors
exception OrderException {
    1: string message,
    2: i32 errorCode
}

// Main order processing service
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Get all orders for a user
    list<Order> getOrdersByUser(1: string userId) throws (1: OrderException ex),
    
    // Process payment for an order
    bool processPayment(1: i64 orderId) throws (1: OrderException ex)
}