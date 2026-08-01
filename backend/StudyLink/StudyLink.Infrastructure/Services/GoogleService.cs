using Google.Apis.Auth;
using Google.Apis.Auth.OAuth2.Responses;
using Microsoft.Extensions.Configuration;
using Newtonsoft.Json;
using StudyLink.Application.Interfaces.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Services
{
    public class GoogleService : IGoogleService
    {
        private readonly IConfiguration _configuration;
        public GoogleService(IConfiguration configuration)
        {
            _configuration = configuration;
        }
        public async Task<TokenResponse> ExchangeCode(string code)
        {
            using var client = new HttpClient();

            var response = await client.PostAsync(
                "https://oauth2.googleapis.com/token",
                new FormUrlEncodedContent(new Dictionary<string, string>
                {
            { "code", code },
            { "client_id", _configuration["Google:ClientId"] },
            { "client_secret", _configuration["Google:ClientSecret"] },
            { "redirect_uri", "http://localhost:5000/google-callback" },
            { "grant_type", "authorization_code" }
                })
            );
            var json = await response.Content.ReadAsStringAsync();
            Console.WriteLine(json);

            response.EnsureSuccessStatusCode();

            var tokenResponse = JsonConvert.DeserializeObject<TokenResponse>(json);
            Console.WriteLine(tokenResponse);
            return tokenResponse;
        }

        public async Task<GoogleJsonWebSignature.Payload> ValidateGoogleToken(string idToken)
        {
            var settings = new GoogleJsonWebSignature.ValidationSettings
            {
                Audience = new[]
                {
                    _configuration["Google:ClientId"]
                }
            };

            return await GoogleJsonWebSignature.ValidateAsync(idToken, settings);
        }

    }
}
