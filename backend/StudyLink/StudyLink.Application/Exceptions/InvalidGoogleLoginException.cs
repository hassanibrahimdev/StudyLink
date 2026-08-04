using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class InvalidGoogleLoginException : AppException
    {
        public InvalidGoogleLoginException() : base("INVALID_GOOGLE_LOGIN", "Invalid Google login credentials.")
        {
        }
    }
}
