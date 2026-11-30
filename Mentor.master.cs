using System;
using System.Web.Security;
using System.Web.UI;

public partial class MentorMaster : MasterPage
{
    protected override void OnPreRender(EventArgs e)
    {
        MentorOverview data = ((MentorPage)Page).GetOverview();
        MentorshipCount.Text = data == null ? "—" : data.Mentorships.Items.Count.ToString("D2");
        ParticipantCount.Text = data == null ? "—" : data.Participants.ToString("D2");
        MentorCount.Text = data == null ? "—" : data.Mentors.ToString("D2");
        string name = Session["name"] as string;
        UserName.Text = String.IsNullOrWhiteSpace(name) ? "Minha conta" : name;
        Initials.Text = StudentPage.Initials(name);
        Semester.Text = DateTime.Today.Year + "." + (DateTime.Today.Month <= 6 ? "1" : "2");
        CurrentYear.Text = DateTime.Today.Year.ToString();
        bool participants = Page.AppRelativeVirtualPath.EndsWith("/Participants.aspx", StringComparison.OrdinalIgnoreCase);
        MentorshipsLink.Attributes["class"] = participants ? "nav-link" : "nav-link active";
        ParticipantsLink.Attributes["class"] = participants ? "nav-link active" : "nav-link";
        if (participants) ParticipantsLink.Attributes["aria-current"] = "page";
        else MentorshipsLink.Attributes["aria-current"] = "page";
        base.OnPreRender(e);
    }

    protected void Logout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        FormsAuthentication.SignOut();
        Response.Redirect("~/Default.aspx", true);
    }
}
