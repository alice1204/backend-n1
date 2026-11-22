using System;
using System.Security.Cryptography;
using System.Text;

namespace YourProjectName
{
    public static class SecurityHelper
    {
        // Hàm băm mật khẩu một chiều bằng chuẩn thuật toán SHA-256
        public static string HashPassword(string plainText)
        {
            if (string.IsNullOrEmpty(plainText)) return "";
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(plainText));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                {
                    sb.Append(b.ToString("x2")); // Xuất dạng chuỗi hexa thường
                }
                return sb.ToString();
            }
        }
    }
}
