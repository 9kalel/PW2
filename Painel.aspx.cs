using System;
using System.Web.Security;

public partial class Painel : AuthPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string email = Session["email"] as string;
        string role = Session["role"] as string;
        // Exige também o cookie autenticado: conhecer o ID de sessão não basta.
        if (!Request.IsAuthenticated || Session["userId"] == null ||
            !(Session["tbl_user_types_id"] is int) || (int)Session["tbl_user_types_id"] <= 0 ||
            String.IsNullOrEmpty(email) || email != User.Identity.Name || !UserRepository.IsValidRole(role))
        {
            Session.Clear();
            FormsAuthentication.SignOut();
            Response.Redirect("~/Default.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
            return;
        }
        UserEmail.Text = email;
        if (role == "aluno")
        {
            Response.Redirect("~/ViewMentorships.aspx", true);
            return;
        }
        if (role == "mentor")
        {
            Response.Redirect("~/MyMentorships.aspx", true);
            return;
        }
        if (role == "professor")
        {
            Response.Redirect("~/AllMentorships.aspx", true);
            return;
        }
        UserName.Text = Session["name"] as string;
        UserRole.Text = role;
    }

    protected void Logout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        FormsAuthentication.SignOut();
        Response.Redirect("~/Default.aspx", false);
        Context.ApplicationInstance.CompleteRequest();
    }
}
