<%@ Page Title="Entrar" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="MainContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="eyebrow">BEM-VINDO DE VOLTA</div>
    <h1>Seu próximo passo<br />começa aqui.</h1>
    <p class="intro">Entre na sua conta e continue sua jornada com a Nexo.</p>
    <asp:Panel ID="SuccessPanel" runat="server" Visible="false" CssClass="message success" role="status">Conta criada! Entre com seu e-mail e sua senha.</asp:Panel>
    <asp:Panel ID="ErrorPanel" runat="server" Visible="false" CssClass="message error" role="alert"><asp:Literal ID="ErrorMessage" runat="server" Mode="Encode" /></asp:Panel>
    <asp:Panel ID="LoginPanel" runat="server" DefaultButton="LoginButton" CssClass="fields">
        <asp:Label runat="server" AssociatedControlID="Email">E-mail</asp:Label>
        <asp:TextBox ID="Email" runat="server" TextMode="Email" MaxLength="254" autocomplete="username" placeholder="voce@exemplo.com" />
        <asp:Label runat="server" AssociatedControlID="Password">Senha</asp:Label>
        <asp:TextBox ID="Password" runat="server" TextMode="Password" MaxLength="128" autocomplete="current-password" placeholder="Sua senha" />
        <asp:Button ID="LoginButton" runat="server" Text="Entrar" CssClass="button" OnClick="Login_Click" />
    </asp:Panel>
    <p class="switch">Ainda não tem uma conta? <a href="Cadastro.aspx">Cadastre-se</a></p>
</asp:Content>
