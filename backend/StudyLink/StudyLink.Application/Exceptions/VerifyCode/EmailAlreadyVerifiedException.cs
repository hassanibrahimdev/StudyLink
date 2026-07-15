using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.VerifyCode
{
    public class EmailAlreadyVerifiedException : AppException
    {
        public EmailAlreadyVerifiedException() : base("EMAIL_ALREADY_VERIFIED", "Email already verified") { }
    }
}
