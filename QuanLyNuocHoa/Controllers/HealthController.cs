using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using QuanLyNuocHoa.Data;
using System;
using System.Threading.Tasks;

namespace QuanLyNuocHoa.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class HealthController : ControllerBase
    {
        private readonly AppDbContext _context;

        public HealthController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<IActionResult> GetHealth()
        {
            bool dbConnected = false;
            string? errorMessage = null;

            try
            {
                dbConnected = await _context.Database.CanConnectAsync();
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
            }

            return Ok(new
            {
                status = "ok",
                dbConnected = dbConnected,
                dbError = errorMessage,
                server = "ASP.NET Core (.NET 9) MVC Web API",
                serverTime = DateTime.Now.ToString("o")
            });
        }
    }
}
