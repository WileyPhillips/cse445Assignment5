<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WebUserControl1.ascx.cs" Inherits="AssignmentFive.WebUserControl1" %>
<div style="padding: 10px; text-align: center">
    <p>
        <asp:TextBox ID="UsernameField" runat="server" Width="200px"></asp:TextBox>
    </p>
    <asp:TextBox ID="PasswordField" Width="200px" runat="server"></asp:TextBox>
    
    
</div>
<div style="padding: 10px; text-align:center">
    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" />
    <%--Will show if error--%>
    <asp:Label ID="Result1" runat="server" Text="" style="display:block; margin-top:5px"></asp:Label>
</div>


