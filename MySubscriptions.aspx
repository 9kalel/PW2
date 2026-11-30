<%@ Page Title="Minhas inscrições | Nexo" Language="C#" MasterPageFile="~/Student.master" Inherits="StudentPage" MaintainScrollPositionOnPostBack="true" Culture="pt-BR" UICulture="pt-BR" %>
<%@ Register Src="~/Controls/MentorshipListing.ascx" TagPrefix="nexo" TagName="MentorshipListing" %>
<asp:Content ID="Header" ContentPlaceHolderID="PageHeader" runat="server">
    <header class="page-heading"><span class="eyebrow">CONECTAR. APRENDER. EVOLUIR.</span><h1>Minhas inscrições<span>.</span></h1><p>Seu próximo passo está marcado. Acompanhe suas mentorias por aqui.</p></header>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <nexo:MentorshipListing ID="Listing" runat="server" OnlySubscriptions="true" />
</asp:Content>
