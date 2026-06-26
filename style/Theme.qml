/**
 * @file Theme.qml
 * @brief 全局主题定义文件，包含所有颜色和尺寸常量
 *        使用单例模式，可在整个应用中访问
 */

pragma Singleton    // 声明为单例，无需实例化即可使用
import QtQuick 2.15

//对象
QtObject {
    // ===== 颜色 =====
    readonly property color bg: "#e8edf5"        // 主背景色
    readonly property color surface: "#ffffff"   // 表面色（卡片、面板）
    readonly property color soft: "#f6f8fb"     // 柔和背景色
    readonly property color line: "#d8e0ec"     // 边框线颜色
    readonly property color text: "#172033"     // 主文本颜色
    readonly property color muted: "#667085"    // 次要文本颜色
    readonly property color subtle: "#94a3b8"   // 微妙文本颜色
    readonly property color blue: "#2563eb"    // 主题蓝色
    readonly property color blueSoft: "#e8f0ff" // 浅蓝色背景
    readonly property color green: "#16a34a"    // 成功绿色
    readonly property color red: "#dc2626"      // 危险红色

    // ===== 大小 =====
    readonly property int radius: 8              // 基础圆角
    readonly property int fontSizeTitle: 20     // 标题字号
    readonly property int fontSizeSection: 18    // 分区标题字号
    readonly property int fontSizeBody: 14      // 正文字号
    readonly property int fontSizeSmall: 12     // 小字号
}
