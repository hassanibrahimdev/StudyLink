using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.ClassExceptions
{
    public class UserAlreadyMemberException : AppException
    {
        public UserAlreadyMemberException() : base("USER_ALREADY_MEMBER", "User is already a member of this class.")
        {
        }
    }
}
