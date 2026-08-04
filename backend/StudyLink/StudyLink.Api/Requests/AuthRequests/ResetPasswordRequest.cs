using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.AuthRequests
{
    public class ResetPasswordRequest
    {
        [Required(ErrorMessage = "Email is required")]
        [EmailAddress(ErrorMessage = "Invalid email address")]
        public required string Email { get; set; }

        [Required(ErrorMessage = "Password is required")]
        [MinLength(8, ErrorMessage = "Password length should be at least 8")]
        public required string Password { get; set; }

        [Required(ErrorMessage = "Confirm password is required")]
        [Compare("Password", ErrorMessage = "Password and confim password should match")]
        public required string ConfirmPassword { get; set; }

        [Required(ErrorMessage = "code is required")]
        public required string Code { get; set; }
    }
}
