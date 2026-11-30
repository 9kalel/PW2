using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;

public partial class ProfessorMaster : MasterPage
{
    protected override void OnPreRender(EventArgs e)
    {
        ProfessorOverview data = ((ProfessorPage)Page).GetOverview();
        MentorshipCount.Text = data == null ? "—" : data.Mentorships.Available.ToString("D2");
        ParticipantCount.Text = data == null ? "—" : data.Participants.ToString("D2");
        MentorCount.Text = data == null ? "—" : data.Mentors.ToString("D2");
        string name = Session["name"] as string;
        UserName.Text = String.IsNullOrWhiteSpace(name) ? "Minha conta" : name;
        Initials.Text = StudentPage.Initials(name);
        Semester.Text = DateTime.Today.Year + "." + (DateTime.Today.Month <= 6 ? "1" : "2");
        CurrentYear.Text = DateTime.Today.Year.ToString();
        SetActive(MentorshipsLink, "AllMentorships.aspx");
        SetActive(MentorsLink, "Mentors.aspx");
        SetActive(StudentsLink, "Students.aspx");
        base.OnPreRender(e);
    }

    private void SetActive(HtmlAnchor link, string path)
    {
        bool active = Page.AppRelativeVirtualPath.EndsWith("/" + path, StringComparison.OrdinalIgnoreCase);
        link.Attributes["class"] = active ? "nav-link active" : "nav-link";
        if (active) link.Attributes["aria-current"] = "page";
        else link.Attributes.Remove("aria-current");
    }

    protected void Logout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        FormsAuthentication.SignOut();
        Response.Redirect("~/Default.aspx", true);
    }
}
