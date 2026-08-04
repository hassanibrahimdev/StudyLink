using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions.ClassExceptions
{
    public class ClassNotFoundException : AppException
    {
        public ClassNotFoundException() : base("CLASS_NOT_FOUND", "Class not found") { }
    }
}
