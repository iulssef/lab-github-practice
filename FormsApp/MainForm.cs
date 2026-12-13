using System.Drawing;
using System.Windows.Forms;

public class MainForm : Form
{
    public MainForm()
    {
        Text = "Первая форма";
        ClientSize = new Size(320, 180);
        var label = new Label { Text = "Добро пожаловать! Привет из двух веток", Location = new Point(20, 20), AutoSize = true };
        var next = new Button { Text = "Перейти", Location = new Point(20, 70), Width = 120 };
        next.Click += (s, e) => { Hide(); new SecondForm().ShowDialog(); Show(); };
        Controls.Add(label);
        Controls.Add(next);
    }
}
