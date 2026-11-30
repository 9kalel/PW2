<%@ Page Title="Minhas mentorias | Nexo" Language="C#" MasterPageFile="~/Mentor.master" Inherits="MentorPage" MaintainScrollPositionOnPostBack="true" Culture="pt-BR" UICulture="pt-BR" %>
<%@ Register Src="~/Controls/MentorListing.ascx" TagPrefix="nexo" TagName="MentorListing" %>
<asp:Content ID="Header" ContentPlaceHolderID="PageHeader" runat="server">
    <header class="page-heading heading-with-action">
        <div><span class="eyebrow">CONECTAR. APRENDER. EVOLUIR.</span><h1>Minhas mentorias<span>.</span></h1><p>Compartilhe conhecimento e acompanhe suas conexões com os alunos.</p></div>
        <button id="newMentorshipButton" type="button" class="primary-button" data-open-dialog="createMentorship"><svg aria-hidden="true"><use href="public/icons.svg#plus" /></svg>Nova mentoria</button>
    </header>
</asp:Content>
<asp:Content ID="Main" ContentPlaceHolderID="MainContent" runat="server">
    <nexo:MentorListing ID="Listing" runat="server" ParticipantsView="false" />
</asp:Content>
