using Google.Apis.Auth;
using Google.Apis.Auth.OAuth2.Responses;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Services
{
    public interface IGoogleService
    {
        public Task<TokenResponse> ExchangeCode(string code);
        public Task<GoogleJsonWebSignature.Payload> ValidateGoogleToken(string idToken);
    }
}
