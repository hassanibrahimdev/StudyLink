using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.AuthRequests
{
    public class LocalLoginRequest
    {
        [Required(ErrorMessage = "Email is required")]
        public required string EmailOrUsername { get; set; }
        [Required(ErrorMessage = "Password is required")]
        public required string Password { get; set; }
    }
}
