<%@ Page Title="Criar conta" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Cadastro.aspx.cs" Inherits="Cadastro" %>
<asp:Content ID="MainContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="eyebrow">COMECE SUA JORNADA</div>
    <h1>Novas conexões.<br />Novas possibilidades.</h1>
    <p class="intro">Crie sua conta para fazer parte da Nexo Mentorias.</p>
    <asp:Panel ID="ErrorPanel" runat="server" Visible="false" CssClass="message error" role="alert"><asp:Literal ID="ErrorMessage" runat="server" Mode="Encode" /></asp:Panel>
    <asp:Panel ID="RegisterPanel" runat="server" DefaultButton="RegisterButton" CssClass="fields">
        <asp:Label runat="server" AssociatedControlID="FullName">Nome</asp:Label>
        <asp:TextBox ID="FullName" runat="server" MaxLength="150" autocomplete="name" placeholder="Seu nome" />
        <asp:Label runat="server" AssociatedControlID="Email">E-mail</asp:Label>
        <asp:TextBox ID="Email" runat="server" TextMode="Email" MaxLength="254" autocomplete="username" placeholder="voce@exemplo.com" />
        <asp:Label runat="server" AssociatedControlID="Password">Senha</asp:Label>
        <asp:TextBox ID="Password" runat="server" TextMode="Password" MaxLength="128" autocomplete="new-password" placeholder="Crie uma senha" aria-describedby="passwordHelp" />
        <small id="passwordHelp">Use de 8 a 128 caracteres.</small>
        <asp:Label runat="server" AssociatedControlID="ConfirmPassword">Confirmar senha</asp:Label>
        <asp:TextBox ID="ConfirmPassword" runat="server" TextMode="Password" MaxLength="128" autocomplete="new-password" placeholder="Repita sua senha" />
        <asp:Button ID="RegisterButton" runat="server" Text="Criar conta" CssClass="button" OnClick="Register_Click" />
    </asp:Panel>
    <p class="switch">Já tem uma conta? <a href="Default.aspx">Entrar</a></p>
</asp:Content>
