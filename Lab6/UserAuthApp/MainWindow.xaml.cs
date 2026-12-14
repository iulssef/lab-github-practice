using System.Diagnostics;
using System.Security.Cryptography;
using System.Windows;

namespace UserAuthApp;

public partial class MainWindow : Window
{
    public MainWindow()
    {
        InitializeComponent();
        Trace.Listeners.Add(new TextWriterTraceListener("auth.log"));
        Trace.AutoFlush = true;
    }

    private void Window_Loaded(object sender, RoutedEventArgs e) => Safe(() =>
    {
        using var db = new UserAuthDbContext();
        cmbQuestion.ItemsSource = db.Questions.ToList();
        cmbQuestion.SelectedIndex = 0;
    });

    private void Register_Click(object sender, RoutedEventArgs e) => Safe(() =>
    {
        string surname = txtSurname.Text.Trim(), name = txtName.Text.Trim();
        string email = txtEmail.Text.Trim(), codeWord = txtCodeWord.Text.Trim();
        var question = cmbQuestion.SelectedItem as SecretQuestion;

        if (surname == "" || name == "" || codeWord == "" || !email.Contains('@')
            || txtPassword.Password.Length < 6 || question == null)
        {
            MessageBox.Show("Заполните все поля. Email с @, пароль от 6 символов.");
            return;
        }

        using var db = new UserAuthDbContext();
        if (db.Users.Any(u => u.Email == email))
        {
            MessageBox.Show("Такой email уже зарегистрирован.");
            return;
        }
        var user = new User
        {
            Фамилия = surname, Имя = name, Email = email, Логин = email,
            ПарольХэш = Hash(txtPassword.Password),
            КодСекретногоВопроса = question.КодСекретногоВопроса,
            КодовоеСлово = codeWord
        };
        Debug.WriteLine($"[AUTH] Сохранение пользователя {email}");
        db.Users.Add(user);
        db.SaveChanges();
        Trace.TraceInformation($"[AUTH] Зарегистрирован пользователь ID={user.КодПользователя}");
        MessageBox.Show("Регистрация выполнена.");
    });

    private void SignIn_Click(object sender, RoutedEventArgs e) => Safe(() =>
    {
        string email = txtEmail.Text.Trim();
        using var db = new UserAuthDbContext();
        var user = db.Users.FirstOrDefault(u => u.Email == email);
        bool ok = user != null && Verify(txtPassword.Password, user.ПарольХэш);
        Trace.WriteLine($"[AUTH] Вход {email}: {(ok ? "успех" : "отказ")}");
        MessageBox.Show(ok ? $"Здравствуйте, {user.Имя}!" : "Неверный email или пароль.");
    });

    // Пароль хранится в виде "соль:хэш" (PBKDF2)
    private static string Hash(string password)
    {
        byte[] salt = RandomNumberGenerator.GetBytes(16);
        byte[] hash = Rfc2898DeriveBytes.Pbkdf2(password, salt, 100_000, HashAlgorithmName.SHA256, 32);
        return Convert.ToBase64String(salt) + ":" + Convert.ToBase64String(hash);
    }

    private static bool Verify(string password, string stored)
    {
        var p = stored.Split(':');
        byte[] hash = Rfc2898DeriveBytes.Pbkdf2(password, Convert.FromBase64String(p[0]), 100_000, HashAlgorithmName.SHA256, 32);
        return CryptographicOperations.FixedTimeEquals(hash, Convert.FromBase64String(p[1]));
    }

    private static void Safe(Action action)
    {
        try { action(); }
        catch (Exception ex)
        {
            Trace.TraceError(ex.ToString());
            MessageBox.Show("Ошибка: " + (ex.InnerException ?? ex).Message);
        }
    }
}
