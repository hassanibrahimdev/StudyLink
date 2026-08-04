using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.VerifyCode
{
    public class VerificationCodeUsedException : AppException
    {
        public VerificationCodeUsedException() : base("CODE_ALREADY_USED", "Verify code already used")
        {
        }
    }
}
