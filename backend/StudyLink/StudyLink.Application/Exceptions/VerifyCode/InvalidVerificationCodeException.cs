using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.VerifyCode
{
    public class InvalidVerificationCodeException : AppException
    {
        public InvalidVerificationCodeException() : base("INVALID_VERIFICATION_CODE", "The verification code is invalid.") { }
    }
}
