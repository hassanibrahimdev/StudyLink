
namespace StudyLink.Application.Exceptions
{
    public class UserSuspendedException : AppException
    {
        public UserSuspendedException() : base("USER_SUSPENDED", "Your account has been suspended") { }
    }
}
