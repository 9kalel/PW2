<%@ Page Title="Todas as mentorias | Nexo" Language="C#" MasterPageFile="~/Professor.master" Inherits="ProfessorPage" MaintainScrollPositionOnPostBack="true" Culture="pt-BR" UICulture="pt-BR" %>
<%@ Register Src="~/Controls/MentorListing.ascx" TagPrefix="nexo" TagName="MentorshipListing" %>
<asp:Content ID="Header" ContentPlaceHolderID="PageHeader" runat="server">
    <h1 class="sr-only">Todas as mentorias</h1>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <nexo:MentorshipListing ID="Listing" runat="server" ParticipantsView="false" />
</asp:Content>
