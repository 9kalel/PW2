<%@ Page Title="Participantes | Nexo" Language="C#" MasterPageFile="~/Mentor.master" Inherits="MentorPage" MaintainScrollPositionOnPostBack="true" Culture="pt-BR" UICulture="pt-BR" %>
<%@ Register Src="~/Controls/MentorListing.ascx" TagPrefix="nexo" TagName="MentorListing" %>
<asp:Content ID="Header" ContentPlaceHolderID="PageHeader" runat="server">
    <header class="page-heading"><span class="eyebrow">CONECTAR. APRENDER. EVOLUIR.</span><h1>Participantes<span>.</span></h1><p>Acompanhe os alunos inscritos em cada uma das suas mentorias.</p></header>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <nexo:MentorListing ID="Listing" runat="server" ParticipantsView="true" />
</asp:Content>
