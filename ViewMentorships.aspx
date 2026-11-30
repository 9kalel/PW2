<%@ Page Title="Mentorias disponíveis | Nexo" Language="C#" MasterPageFile="~/Student.master" Inherits="StudentPage" MaintainScrollPositionOnPostBack="true" Culture="pt-BR" UICulture="pt-BR" %>
<%@ Register Src="~/Controls/MentorshipListing.ascx" TagPrefix="nexo" TagName="MentorshipListing" %>
<asp:Content ID="Header" ContentPlaceHolderID="PageHeader" runat="server">
    <header class="page-heading"><span class="eyebrow">CONECTAR. APRENDER. EVOLUIR.</span><h1>Mentorias disponíveis<span>.</span></h1><p>Encontre apoio, compartilhe desafios e dê o próximo passo na sua formação.</p></header>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <nexo:MentorshipListing ID="Listing" runat="server" OnlySubscriptions="false" />
</asp:Content>
