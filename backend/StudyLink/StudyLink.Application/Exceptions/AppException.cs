using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Exceptions
{
    public abstract class AppException : Exception
    {
        public string ErrorCode { get; }
        protected AppException(string errorCode, string message) : base(message)
        {
            ErrorCode = errorCode;
        }
    }
}
