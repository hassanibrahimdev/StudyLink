using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public class InvalidApiVersionException : Exception
    {
        public InvalidApiVersionException(string message) : base(message) { }

    }
}
