using System;
using System.Data.SqlClient;

public partial class Cadastro : AuthPage
{
    protected void Register_Click(object sender, EventArgs e)
    {
        ErrorPanel.Visible = false;
        string name = FullName.Text.Trim();
        string email = UserRepository.NormalizeEmail(Email.Text);
        string password = Password.Text;
        string confirmation = ConfirmPassword.Text;
        Password.Text = ConfirmPassword.Text = String.Empty;
        if (String.IsNullOrWhiteSpace(name) || name.Length > 150)
        {
            ShowError("Informe seu nome com até 150 caracteres.");
            return;
        }
        if (!UserRepository.IsValidEmail(email))
        {
            ShowError("Informe um e-mail válido com até 254 caracteres.");
            return;
        }
        if (String.IsNullOrWhiteSpace(password) || password.Length < 8 || password.Length > 128)
        {
            ShowError("A senha deve ter de 8 a 128 caracteres.");
            return;
        }
        if (password != confirmation)
        {
            ShowError("As senhas não coincidem.");
            return;
        }
        try
        {
            new UserRepository().Create(name, email, PasswordHasher.Hash(password));
            Response.Redirect("~/Default.aspx?cadastro=sucesso", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        catch (SqlException ex)
        {
            if (ex.Number == 2601 || ex.Number == 2627)
                ShowError("Este e-mail já está cadastrado. Acesse sua conta.");
            else
            {
                System.Diagnostics.Trace.TraceError("Falha no cadastro (SQL): {0}", ex.Number);
                ShowError("Não foi possível acessar o banco de dados. Tente novamente mais tarde.");
            }
        }
        catch (System.Configuration.ConfigurationErrorsException)
        {
            ShowError("O cadastro ainda não foi configurado. Entre em contato com o responsável pela plataforma.");
        }
    }

    private void ShowError(string message)
    {
        ErrorMessage.Text = message;
        ErrorPanel.Visible = true;
    }
}
