/**
 * Thrift 文件定义消息类型枚举
 */

namespace py message_types
namespace java com.example.message

/**
 * 消息类型枚举
 */
enum MessageType {
    UNKNOWN = 0,
    REQUEST = 1,
    RESPONSE = 2,
    NOTIFICATION = 3,
    ERROR = 4,
    HEARTBEAT = 5,
}
