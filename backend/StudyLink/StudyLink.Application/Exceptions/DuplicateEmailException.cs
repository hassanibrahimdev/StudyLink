using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class DuplicateEmailException : AppException
    {
        public DuplicateEmailException() : base("EMAIL_ALREADY_EXISTS", "Email already exists") { }
    }
}
