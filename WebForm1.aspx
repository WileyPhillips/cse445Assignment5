<%@ Page Title="Submission" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="AssignmentFive.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        table, th, td{
            border:1px solid black;
        }
    </style>
    <pre>
        All components are testable within the GUI.
        The TryIt functions are integrated 
        directly into the assignment.
    </pre>
    <h2>Application and Components Summary Table</h2>
    <h3>Wiley Phillips 100%</h3>
    <table border="1">
        <tr>
            <th>Provider Name</th>
            <th>Page and component type</th>
            <th>Component Description</th>
            <th>Actual Resources</th>
        </tr>
        <tr>
            <td>
                Wiley
            </td>
            <td>
                User Control (.ascx)
                <br />
                <a href="Default.aspx">TryIt (on page load)</a>
            </td>
            <td>
                <b>LoginControl:</b> Handles user authentication.
                <br />
                <b>Inputs:</b> UsernameField.Text (string), PasswordField.Text (string).
                <br />
                <b>Output:</b> Creates a cookie and redirects on success; displays an error message on failure.
            </td>
            <td>
                <b>Resources:</b> WebUserControl1.ascx and WebUserControl1.ascx.cs.
                <br />
                <b>Used:</b> On Default.aspx. The Button1_Click event contains the logic.
            </td>
        </tr>

        <tr>
            <td>
                Wiley
            </td>
            <td>
                Cookie (Data Management)
                <br />
                (Tested via login)
            </td>
            <td>
                <b>"CurrentCookie":</b> Stores the users login status to persist the session.
                <br />
                <b>Inputs:</b> Stores Username and timestamp string values.
                <br />
                <b>Output:</b> A cookie file set to expire in 1 day.
            </td>
            <td>
                <b>Resources:</b> HttpCookie class.
                <br />
                <b>Used:</b> Created in WebUserControl1.ascx.cs. Read in Default.aspx.cs Page_Load to show/hide controls.
            </td>
        </tr>

        <tr>
            <td>
                Wiley
            </td>
            <td>
                WCF Service (.svc)
                <br />
                <a href="Default.aspx">TryIt (Calculator)</a>
                <br />
                Must login first.
                <br />
                <a href="Default.aspx">Service Link</a>
            </td>
            <td>
                <b>TempConverter Service:</b> Provides temperature conversion functions.
                <br />
                <b>Operations:</b> c2f(int c), f2c(int f)
                <br />
                <b>Output:</b> int (the converted temperature).
            </td>
            <td>
                <b>Resources:</b> Service1.svc.cs and IService1.cs.
                <br />
                <b>Used:</b> Deployed to WebStrar. Called by ButtonCF_Click and ButtonFC_Click in Default.aspx.cs.
            </td>
        </tr>
    </table>
</asp:Content>
