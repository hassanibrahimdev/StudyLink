namespace StudyLink.Application.Exceptions
{
    public class InvalidGithubLoginException : AppException
    {
        public InvalidGithubLoginException() : base("INVALID_GITHUB_LOGIN", "Invalid GitHub login credentials.")
        {
        }
    }
}
