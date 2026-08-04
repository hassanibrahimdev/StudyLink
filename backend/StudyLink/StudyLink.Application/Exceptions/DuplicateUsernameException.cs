using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class DuplicateUsernameException : AppException
    {
        public DuplicateUsernameException() : base("USERNAME_ALREADY_EXISTS", "Username already exists") { }
    }
}
