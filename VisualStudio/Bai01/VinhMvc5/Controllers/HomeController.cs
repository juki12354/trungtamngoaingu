using System.Web.Mvc;
using VinhMvc5.Models;

namespace VinhMvc5.Controllers
{
    public class HomeController : Controller
    {
        public ActionResult Index()
        {
            return View(new Course
            {
                Name = "Tiếng Anh giao tiếp",
                Description = "Luyện chào hỏi, giới thiệu bản thân và trò chuyện trong các tình huống quen thuộc."
            });
        }
    }
}
