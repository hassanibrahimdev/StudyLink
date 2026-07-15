using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class EmailNotVerifiedException : AppException
    {
        public EmailNotVerifiedException() : base("EMAIL_NOT_VERIFIED", "Email Address has not been verified") { }
    }
}
