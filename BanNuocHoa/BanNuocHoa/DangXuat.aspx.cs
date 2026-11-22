using System;

namespace BanNuocHoa
{
    public partial class DangXuat : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("DangNhap.aspx");
        }
    }
}
