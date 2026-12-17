using System.Web;
using System.Web.Mvc;
using System.Web.Routing;

namespace VinhMvc5
{
    public class MvcApplication : HttpApplication
    {
        protected void Application_Start()
        {
            RouteTable.Routes.MapRoute("Default", "{controller}/{action}",
                new { controller = "Home", action = "Index" });
        }
    }
}
