namespace FreshMart.Helpers
{
    public class ImageHelper
    {
        // Trả về ảnh trong wwwroot/images/{folder}, thiếu file thì dùng ảnh thay thế
        public static string Path(IWebHostEnvironment env, string folder, string? fileName, string fallback)
        {
            if (!string.IsNullOrEmpty(fileName) &&
                File.Exists(System.IO.Path.Combine(env.WebRootPath, "images", folder, fileName)))
            {
                return $"~/images/{folder}/{fileName}";
            }

            return $"~/images/{fallback}";
        }

    }
}
