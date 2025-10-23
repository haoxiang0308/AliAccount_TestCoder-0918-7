namespace java com.example.orderservice
namespace py order_service

// Структура для элемента заказа
struct OrderItem {
    1: i32 productId,
    2: i32 quantity,
    3: double price
}

// Структура для заказа
struct Order {
    1: i32 orderId,
    2: list<OrderItem> items,
    3: string customerName,
    4: string customerEmail,
    5: double totalAmount,
    6: string status
}

// Исключение для ошибок
exception OrderException {
    1: string message
}

// Сервис для обработки заказов
service OrderService {
    // Создать заказ
    Order createOrder(1: list<OrderItem> items, 2: string customerName, 3: string customerEmail) throws (1: OrderException ex),
    
    // Получить заказ по ID
    Order getOrder(1: i32 orderId) throws (1: OrderException ex),
    
    // Обновить статус заказа
    void updateOrderStatus(1: i32 orderId, 2: string status) throws (1: OrderException ex),
    
    // Удалить заказ
    void deleteOrder(1: i32 orderId) throws (1: OrderException ex)
}