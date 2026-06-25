#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    // 创建Qt应用程序实例
    QGuiApplication app(argc, argv);

    // 创建QML应用引擎
    QQmlApplicationEngine engine;
    // const QUrl url(QStringLiteral("qrc:/MyNextTodo/main.qml"));
    // QObject::connect(
    //     &engine,
    //     &QQmlApplicationEngine::objectCreated,
    //     &app,
    //     [url](QObject *obj, const QUrl &objUrl) {
    //         if (!obj && url == objUrl)
    //             QCoreApplication::exit(-1);
    //     },
    //     Qt::QueuedConnection);
    // engine.load(url);

    // 加载主 QML
    engine.load(QUrl(QStringLiteral("qrc:/MyNextTodo/main.qml")));

    // 进入应用程序主循环
    return app.exec();
}
