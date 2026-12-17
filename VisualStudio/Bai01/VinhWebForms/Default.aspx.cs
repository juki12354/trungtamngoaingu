using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace VinhWebForms
{
    public partial class CoursePage : Page
    {
        protected Label CourseName;
        protected Label Description;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            CourseName.Text = "Tiếng Anh giao tiếp";
            Description.Text = "Luyện chào hỏi, giới thiệu bản thân và trò chuyện trong các tình huống quen thuộc.";
        }
    }
}
