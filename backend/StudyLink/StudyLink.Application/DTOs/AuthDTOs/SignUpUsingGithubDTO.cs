using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.DTOs.AuthDTOs
{
    public class SignUpUsingGithubDTO
    {
        public required string FirstName { get; set; }
        public required string LastName { get; set; }
        public required string Username { get; set; }
        public required string Email { get; set; }
        public required string ProviderId { get; set; }
        public required bool EmailVerified { get; set; }
    }
}
