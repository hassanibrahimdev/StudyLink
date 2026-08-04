using StudyLink.Api.Requests.AuthRequests;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Exceptions.ClassExceptions;
using StudyLink.Application.Exceptions.VerifyCode;

namespace StudyLink.Api.Middleware
{
    public class ExceptionMiddleware
    {
        private readonly RequestDelegate _next;
        private readonly ILogger<ExceptionMiddleware> _logger;

        public ExceptionMiddleware(
            RequestDelegate next,
            ILogger<ExceptionMiddleware> logger)
        {
            _next = next;
            _logger = logger;
        }
        public async Task InvokeAsync(HttpContext context)
        {
            try
            {
                await _next(context);
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, ex.Message);

                await HandleExceptionAsync(context, ex);
            }
        }

        private static async Task HandleExceptionAsync(
            HttpContext context,
            Exception exception)
        {
            context.Response.ContentType = "application/json";

            var statusCode = exception switch
            {

                InvalidVerificationCodeException => StatusCodes.Status400BadRequest,
                InvalidGoogleLoginException => StatusCodes.Status400BadRequest,
                InvalidGithubLoginException => StatusCodes.Status400BadRequest,
                InvalidApiVersionException => StatusCodes.Status400BadRequest,
                UserNotFoundException => StatusCodes.Status400BadRequest,
                VerificationCodeExpiredException => StatusCodes.Status400BadRequest,
                InvalidCredentialsException => StatusCodes.Status401Unauthorized,
                InsufficientPermissionsException => StatusCodes.Status403Forbidden,
                EmailNotVerifiedException => StatusCodes.Status403Forbidden,
                EmailNotVerifiedByGoogleException => StatusCodes.Status403Forbidden,
                UserRestrictedException => StatusCodes.Status403Forbidden,
                UserSuspendedException => StatusCodes.Status403Forbidden,
                UserAlreadyMemberException => StatusCodes.Status409Conflict,
                DuplicateUsernameException => StatusCodes.Status409Conflict,
                ClassNotFoundException => StatusCodes.Status404NotFound,
                DuplicateEmailException => StatusCodes.Status409Conflict,
                EmailAlreadyVerifiedException => StatusCodes.Status409Conflict,
                VerificationCodeUsedException => StatusCodes.Status409Conflict,
                _ => StatusCodes.Status500InternalServerError
            };

            context.Response.StatusCode = statusCode;

            var response = new
            {

                StatusCode = statusCode,
                ErrorCode = exception is AppException appEx
                    ? appEx.ErrorCode
                    : "INTERNAL_SERVER_ERROR",
                Message = exception.Message
            };

            await context.Response.WriteAsJsonAsync(response);
        }
    }
}
