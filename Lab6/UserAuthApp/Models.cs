using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace UserAuthApp;

[Table("СекретныйВопрос")]
public class SecretQuestion
{
    [Key] public int КодСекретногоВопроса { get; set; }
    public string ТекстВопроса { get; set; }
}

[Table("Пользователь")]
public class User
{
    [Key] public int КодПользователя { get; set; }
    public string Фамилия { get; set; }
    public string Имя { get; set; }
    public string Email { get; set; }
    public string Логин { get; set; }
    public string ПарольХэш { get; set; }
    public int КодСекретногоВопроса { get; set; }
    public string КодовоеСлово { get; set; }
}

public class UserAuthDbContext : DbContext
{
    public DbSet<User> Users => Set<User>();
    public DbSet<SecretQuestion> Questions => Set<SecretQuestion>();

    protected override void OnConfiguring(DbContextOptionsBuilder o) =>
        o.UseSqlServer(@"Server=.\SQLEXPRESS;Database=UserAuthDB;Trusted_Connection=True;TrustServerCertificate=True");
}
