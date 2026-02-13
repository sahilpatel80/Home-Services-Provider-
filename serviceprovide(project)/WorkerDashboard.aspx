<%@ Page Language="C#" AutoEventWireup="true" CodeFile="WorkerDashboard.aspx.cs" Inherits="serviceprovide_project_.WorkerDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Worker Dashboard</title>
    <style>
        body { font-family: 'Segoe UI'; background: #eef2f7; }
        .container { width: 90%; margin: 30px auto; background: #fff; border-radius: 12px; padding: 20px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        h2 { color: #007bff; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
        th { background: #007bff; color: white; }
        .btn { border: none; padding: 6px 12px; border-radius: 5px; cursor: pointer; color: #fff; }
        .accept { background: #28a745; }
        .reject { background: #dc3545; }
    </style>
</head>
<body>
    <form runat="server">
        <div class="container">
            <h2>Welcome, Worker Dashboard</h2>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="BookingId" HeaderText="Booking ID" />
                    <asp:BoundField DataField="ServiceName" HeaderText="Service" />
                    <asp:BoundField DataField="UserName" HeaderText="Customer" />
                    <asp:BoundField DataField="BookingDate" HeaderText="Date" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button ID="btnAccept" runat="server" Text="Accept" CssClass="btn accept" CommandName="Accept" CommandArgument='<%# Eval("BookingId") %>' />
                            <asp:Button ID="btnReject" runat="server" Text="Reject" CssClass="btn reject" CommandName="Reject" CommandArgument='<%# Eval("BookingId") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
