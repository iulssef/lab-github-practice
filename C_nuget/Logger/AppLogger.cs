using System;

namespace AppLogging
{
    // public: виден в любом проекте, подключившем пакет
    public class Logger
    {
        private readonly MessageFormatter _formatter = new MessageFormatter();

        public int Count { get; private set; }

        public void Info(string message) { Write("INFO", message); }
        public void Warning(string message) { Write("WARNING", message); }
        public void Error(string message) { Write("ERROR", message); }

        // internal: доступен только внутри этой сборки (пакета)
        internal void Write(string level, string message)
        {
            Count++;
            Console.WriteLine(_formatter.Format(level, message));
        }
    }

    // internal-класс: пользователь пакета его не видит
    internal class MessageFormatter
    {
        public string Format(string level, string message)
        {
            return $"[{DateTime.Now:HH:mm:ss}] {level}: {message}";
        }
    }
}
