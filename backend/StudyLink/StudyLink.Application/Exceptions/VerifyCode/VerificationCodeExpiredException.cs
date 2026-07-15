using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.VerifyCode
{
    public class VerificationCodeExpiredException : AppException
    {
        public VerificationCodeExpiredException() : base("VERIFICATION_CODE_EXPIRED", "Your verification code has expired.Request a new one.") { }
    }
}
