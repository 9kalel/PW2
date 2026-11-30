using System;
using System.Data.SqlClient;
using System.Web.Security;

public partial class _Default : AuthPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) SuccessPanel.Visible = Request.QueryString["cadastro"] == "sucesso";
    }

    protected void Login_Click(object sender, EventArgs e)
    {
        ErrorPanel.Visible = SuccessPanel.Visible = false;
        string email = UserRepository.NormalizeEmail(Email.Text);
        string password = Password.Text;
        Password.Text = String.Empty;
        if (!UserRepository.IsValidEmail(email) || String.IsNullOrEmpty(password) || password.Length > 128)
        {
            ShowError("Informe um e-mail válido e sua senha.");
            return;
        }
        try
        {
            UserAccount user = new UserRepository().FindByEmail(email);
            if (user == null || !PasswordHasher.Verify(password, user.PasswordHash) ||
                user.UserTypeId <= 0 || !UserRepository.IsValidRole(user.Role))
            {
                ShowError("E-mail ou senha inválidos, ou perfil sem acesso.");
                return;
            }
            Session.Clear();
            Session["userId"] = user.Id;
            Session["name"] = user.Name;
            Session["email"] = user.Email;
            Session["role"] = user.Role;
            Session["tbl_user_types_id"] = user.UserTypeId;
            FormsAuthentication.SetAuthCookie(user.Email, false);
            Response.Redirect(user.Role == "aluno" ? "~/ViewMentorships.aspx" :
                user.Role == "mentor" ? "~/MyMentorships.aspx" : "~/AllMentorships.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        catch (SqlException ex)
        {
            System.Diagnostics.Trace.TraceError("Falha no login (SQL): {0}", ex.Number);
            ShowError("Não foi possível acessar o banco de dados. Tente novamente mais tarde.");
        }
        catch (System.Configuration.ConfigurationErrorsException)
        {
            ShowError("O acesso ao banco de dados ainda não foi configurado.");
        }
    }

    private void ShowError(string message)
    {
        ErrorMessage.Text = message;
        ErrorPanel.Visible = true;
    }
}
