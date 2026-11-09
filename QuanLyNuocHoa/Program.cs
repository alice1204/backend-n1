using Microsoft.AspNetCore.Builder;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.FileProviders;
using Microsoft.Extensions.Hosting;
using QuanLyNuocHoa.Data;
using System;
using System.Collections.Generic;
using System.IO;

var builder = WebApplication.CreateBuilder(args);

// Cấu hình Kestrel lắng nghe cổng 3000
builder.WebHost.UseUrls("http://localhost:3000");

// 1. Cấu hình DbContext kết nối SQL Server (Windows Authentication)
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
    ?? "Server=.\\SQLEXPRESS;Database=quanlynuochoa;Trusted_Connection=True;TrustServerCertificate=True;MultipleActiveResultSets=true;";

builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlServer(connectionString));

// 2. Cấu hình CORS cho phép gọi API từ mọi nguồn
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
    {
        policy.AllowAnyOrigin()
              .AllowAnyMethod()
              .AllowAnyHeader();
    });
});

// 3. Đăng ký MVC Controllers & Views
builder.Services.AddControllersWithViews()
    .AddJsonOptions(options =>
    {
        options.JsonSerializerOptions.PropertyNameCaseInsensitive = true;
    });

var app = builder.Build();

// 4. Tự động kiểm tra và khởi tạo CSDL / Bảng / Dữ liệu mẫu khi khởi động
using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    try
    {
        await db.EnsureDatabaseAndSeedAsync();
        Console.ForegroundColor = ConsoleColor.Green;
        Console.WriteLine("====================================================================");
        Console.WriteLine("[SQL Server] KẾT NỐI VÀ KHỞI TẠO CSDL THÀNH CÔNG!");
        Console.WriteLine("[SQL Server] Database: quanlynuochoa (SQLEXPRESS)");
        Console.WriteLine("[Web Server] Đang chạy tại: http://localhost:3000");
        Console.WriteLine("====================================================================");
        Console.ResetColor();
    }
    catch (Exception ex)
    {
        Console.ForegroundColor = ConsoleColor.Yellow;
        Console.WriteLine($"[SQL Server] Cảnh báo kết nối CSDL: {ex.Message}");
        Console.WriteLine("[SQL Server] Hãy đảm bảo dịch vụ SQL Server (SQLEXPRESS) đang chạy.");
        Console.ResetColor();
    }
}

// 5. Cấu hình Middleware
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
}

app.UseCors("AllowAll");

// 6. Phục vụ giao diện Frontend tĩnh trực tiếp từ thư mục gốc dự án
var parentDir = Path.GetFullPath(Path.Combine(app.Environment.ContentRootPath, ".."));
if (Directory.Exists(parentDir))
{
    var fileProvider = new PhysicalFileProvider(parentDir);

    app.UseDefaultFiles(new DefaultFilesOptions
    {
        FileProvider = fileProvider,
        DefaultFileNames = new List<string> { "trang-chu.html" }
    });

    app.UseStaticFiles(new StaticFileOptions
    {
        FileProvider = fileProvider,
        RequestPath = ""
    });
}

// Phục vụ thêm static files nội bộ của wwwroot (nếu có)
app.UseStaticFiles();

app.UseRouting();
app.UseAuthorization();

// 7. Định tuyến Controllers & API
app.MapControllers();
app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
