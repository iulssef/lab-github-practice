using System.Drawing;
using System.Windows.Forms;

public class SecondForm : Form
{
    public SecondForm()
    {
        Text = "Вторая форма";
        ClientSize = new Size(320, 180);
        var label = new Label { Text = "Это вторая форма", Location = new Point(20, 20), AutoSize = true };
        var back = new Button { Text = "Назад", Location = new Point(20, 70), Width = 120 };
        back.Click += (s, e) => Close();
        Controls.Add(label);
        Controls.Add(back);
        var hello = new Button { Text = "Привет", Location = new Point(160, 70), Width = 120 };
        hello.Click += (s, e) => MessageBox.Show("Привет из ветки Addfunction!");
        Controls.Add(hello);
    }
}
