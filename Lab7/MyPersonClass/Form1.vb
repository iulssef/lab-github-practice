Imports System
Imports System.Windows.Forms

Public Class Form1
    Private Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        If String.IsNullOrWhiteSpace(TextBox1.Text) OrElse String.IsNullOrWhiteSpace(TextBox2.Text) Then
            MessageBox.Show("Введите имя и фамилию сотрудника.", "Внимание!", MessageBoxButtons.OK, MessageBoxIcon.Warning)
            Return
        End If
        Dim Employee As New Person()
        Employee.FirstName = TextBox1.Text
        Employee.LastName = TextBox2.Text
        Dim DOB As Date = DateTimePicker1.Value.Date
        MessageBox.Show($"{Employee.FirstName} {Employee.LastName}, возраст: {Employee.Age(DOB)}", "Класс Person")
    End Sub
End Class
