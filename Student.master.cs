using System;
using System.Web.Security;
using System.Web.UI;

public partial class StudentMaster : MasterPage
{
    protected override void OnPreRender(EventArgs e)
    {
        StudentPage page = (StudentPage)Page;
        MentorshipSnapshot data = page.GetSnapshot();
        AvailableCount.Text = data == null ? "—" : data.Available.ToString("D2");
        SubscriptionCount.Text = data == null ? "—" : data.Subscriptions.ToString("D2");
        MentorCount.Text = data == null ? "—" : data.Mentors.ToString("D2");
        SidebarCount.Text = data == null ? "—" : data.Subscriptions.ToString();
        string name = Session["name"] as string;
        UserName.Text = String.IsNullOrWhiteSpace(name) ? "Minha conta" : name;
        Initials.Text = StudentPage.Initials(name);
        Semester.Text = DateTime.Today.Year + "." + (DateTime.Today.Month <= 6 ? "1" : "2");
        bool subscriptions = Page.AppRelativeVirtualPath.EndsWith("/MySubscriptions.aspx", StringComparison.OrdinalIgnoreCase);
        ExploreLink.Attributes["class"] = subscriptions ? "nav-link" : "nav-link active";
        SubscriptionsLink.Attributes["class"] = subscriptions ? "nav-link active" : "nav-link";
        if (subscriptions) SubscriptionsLink.Attributes["aria-current"] = "page";
        else ExploreLink.Attributes["aria-current"] = "page";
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
