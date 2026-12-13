using System;
using AppLogging;

class Program
{
    static void Main()
    {
        Console.OutputEncoding = System.Text.Encoding.UTF8;
        var log = new Logger();               // public-класс из пакета
        log.Info("Приложение запущено");      // public-методы
        log.Warning("Это предупреждение");
        log.Error("Это ошибка");
        Console.WriteLine($"Всего сообщений: {log.Count}");

        // Демонстрация internal: уберите // и соберите заново, будет ошибка CS0122
        // var f = new MessageFormatter();
        // log.Write("INFO", "так нельзя");
    }
}
