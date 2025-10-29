namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Типы статусов заказа
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Структура заказа
struct Order {
    1: required i64 id,
    2: required string customerName,
    3: required string customerEmail,
    4: required list<OrderItem> items,
    5: required double totalAmount,
    6: required string currency = "USD",
    7: required i64 createdAt,
    8: required OrderStatus status = OrderStatus.PENDING,
    9: optional string shippingAddress,
    10: optional string notes
}

// Структура элемента заказа
struct OrderItem {
    1: required i64 productId,
    2: required string productName,
    3: required i32 quantity,
    4: required double unitPrice
}

// Исключение для ошибок сервиса
exception OrderException {
    1: required i32 code,
    2: required string message
}

// Основной сервис для обработки заказов
service OrderService {
    // Создать новый заказ
    Order createOrder(1: Order order) throws (1: OrderException ex),
    
    // Получить заказ по ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Обновить статус заказа
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderException ex),
    
    // Получить все заказы клиента
    list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
    
    // Получить все заказы с определенным статусом
    list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex),
    
    // Отменить заказ
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Получить общую статистику заказов
    map<OrderStatus, i32> getOrderStats() throws (1: OrderException ex)
}