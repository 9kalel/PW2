<%@ Page Title="Minha conta" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Painel.aspx.cs" Inherits="Painel" %>
<asp:Content ID="MainContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="eyebrow">VOCÊ ESTÁ NA NEXO</div>
    <h1>Que bom ter<br />você aqui.</h1>
    <p class="intro">Sua conexão com novas possibilidades começa agora.</p>
    <div class="account-card">
        <span>Nome</span><strong><asp:Literal ID="UserName" runat="server" Mode="Encode" /></strong>
        <span>E-mail</span><strong><asp:Literal ID="UserEmail" runat="server" Mode="Encode" /></strong>
        <span>Perfil</span><strong><asp:Literal ID="UserRole" runat="server" Mode="Encode" /></strong>
    </div>
    <asp:Button ID="LogoutButton" runat="server" Text="Sair da conta" CssClass="button" OnClick="Logout_Click" />
</asp:Content>
