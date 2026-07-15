using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class InvalidCredentialsException : AppException
    {
        public InvalidCredentialsException() : base("INVALID_CREDENTIALS", "Invalid email or password") { }

    }
}
