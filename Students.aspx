<%@ Page Title="Mentorados | Nexo" Language="C#" MasterPageFile="~/Professor.master" Inherits="ProfessorPage" MaintainScrollPositionOnPostBack="true" Culture="pt-BR" UICulture="pt-BR" %>
<%@ Register Src="~/Controls/CommunityListing.ascx" TagPrefix="nexo" TagName="CommunityListing" %>
<asp:Content ID="Header" ContentPlaceHolderID="PageHeader" runat="server">
    <header class="page-heading"><span class="eyebrow">CONECTAR. APRENDER. EVOLUIR.</span><h1>Mentorados<span>.</span></h1><p>Conheça as pessoas que fazem parte da nossa comunidade acadêmica.</p></header>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <nexo:CommunityListing ID="Listing" runat="server" MentorsView="false" />
</asp:Content>
