using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.ClassExceptions
{
    public class InsufficientPermissionsException : AppException
    {
        public InsufficientPermissionsException() : base("INSUFFICIENT_PERMISSIONS", "Insufficient permissions")
        {
        }
    }
}
