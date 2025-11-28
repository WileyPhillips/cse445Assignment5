<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AssignmentFive._Default" %>

<%@ Register Src="~/WebUserControl1.ascx" TagPrefix="uc1" TagName="WebUserControl1" %>


<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <%--Login area--%>
        <div class="row">
            <asp:Label ID="UserLabel" runat="server" Text="User:" />
            <uc1:WebUserControl1 runat="server" id="WebUserControl1" />
            
        </div>
        <%--Takes you to page with table--%>
        <div style="padding:20px;">
            <asp:Button ID="btnSubmissionPage" runat="server"
                Text="View Submission Details"
                OnClick="btnSubmissionPage_Click"
                CssClass="btn btn-primary" />
        </div>
        <asp:Panel ID="TheSite" runat="server">
            <%--C to F Converter--%>
            <div style="float: left; padding: 20px; text-align: center;">
                Celsius to Fahrenheit (integer only)<br />
                <asp:TextBox ID="LabelCF" runat="server" Width="127px"></asp:TextBox><br />
                <asp:Button ID="ButtonCF" runat="server" OnClick="ButtonCF_Click" Text="Calculate" Width="74px" /><br />
                <asp:Label ID="ResultCF" runat="server" Text="TBD"></asp:Label>&nbsp;<span>degrees Fahrenheit</span>
            </div>

            <%--F to C Converter--%>
            <div style="float: left; padding: 20px; text-align: center;">
                Fahrenheit to Celsius (integer only)<br />
                <asp:TextBox ID="LabelFC" runat="server" Width="127px"></asp:TextBox><br />
                <asp:Button ID="ButtonFC" runat="server" OnClick="ButtonFC_Click" Text="Calculate" Width="74px" /><br />
                <asp:Label ID="ResultFC" runat="server" Text="TBD"></asp:Label>&nbsp;<span>degrees Celsius</span>
            </div>
        </asp:Panel>
        <%--Test Instructions--%>
        <p id="TestInstructions" runat="server">
            All testable in GUI so no separate TryIt pages.
            Login Page (User Controls) Instructions:
            This page has my user control which is the login. Top textfield is username enter "TA"
            and bottom textfield is password enter "Cse445!". This page is also half of testing cookies as once
            you log in a cookie will be created that will keep you logged in (unless you manually delete cookie
            in dev tools) for 1 day.
            To test my remote web service please log in first.
            Then just input integer values in the text fields and hit calculate.
            As you are logged in by that point if you exit and comeback the cookie will
            keep you logged in.
        </p>
    </main>

</asp:Content>
