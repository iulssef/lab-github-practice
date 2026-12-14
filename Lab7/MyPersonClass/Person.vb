Imports System

Public Class Person
    Private Name1 As String = ""
    Private Name2 As String = ""

    Public Property FirstName As String
        Get
            Return Name1
        End Get
        Set(value As String)
            Name1 = If(value, "").Trim()
        End Set
    End Property

    Public Property LastName As String
        Get
            Return Name2
        End Get
        Set(value As String)
            Name2 = If(value, "").Trim()
        End Set
    End Property

    ' Полных лет; refDate нужна только для тестов (по умолчанию сегодня)
    Public Function Age(Birthday As Date, Optional refDate As Date? = Nothing) As Integer
        Dim today As Date = If(refDate, Date.Today).Date
        If Birthday.Date > today Then
            Throw New ArgumentOutOfRangeException(NameOf(Birthday), "Дата рождения не может быть в будущем.")
        End If
        Dim years As Integer = today.Year - Birthday.Year
        If Birthday.Date > today.AddYears(-years) Then years -= 1
        Return years
    End Function
End Class
