using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Approval_System
{
	public partial class sidebar : System.Web.UI.UserControl
	{
		protected void Page_Load(object sender, EventArgs e)
		{
			if (Session["username"] == null)
			{
				Response.Redirect("LoginPage.aspx");
				return;
			}

			
		}
		protected void btntrack_Click(object sender, EventArgs e)
		{
			// Example: redirect to GatePass view page
			Response.Redirect("GatePass.aspx");
		}
	}
}