using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.VerifyCode
{
    public class EmailNotVerifiedByGoogleException : AppException
    {
        public EmailNotVerifiedByGoogleException() : base("UNVERIFIED_EMAIL", "Email is not verified by Google.")
        {
        }
    }
}
