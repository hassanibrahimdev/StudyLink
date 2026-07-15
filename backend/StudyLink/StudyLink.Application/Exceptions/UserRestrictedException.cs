using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class UserRestrictedException : AppException
    {
        public UserRestrictedException() : base("USER_Restricted", "Your account has been restricted") { }
    }
}
