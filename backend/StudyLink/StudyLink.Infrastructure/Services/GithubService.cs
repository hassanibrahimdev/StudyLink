using Microsoft.Extensions.Configuration;
using StudyLink.Application.Interfaces.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http.Headers;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Services
{
    public class GithubService : IGithubService
    {
        private readonly HttpClient _httpClient;
        private readonly IConfiguration _configuration;
        public GithubService( HttpClient httpClient, IConfiguration configuration)
        {
            _httpClient = httpClient;
            _configuration = configuration;
        }
        public async Task<string?> GetAccessTokenAsync(string code,string platform)
        {

            var values = new Dictionary<string, string>
            {
                { "client_id",(platform == "Web")?_configuration["Github:ClientIdWeb"]: _configuration["Github:ClientIdMobile"] },
                { "client_secret", (platform == "Web")? _configuration["Github:ClientSecretWeb"]: _configuration["Github:ClientSecretMobile"] },
                { "code", code},
                { "redirect_uri", (platform == "Web")? "http://localhost:5000/github-callback" : "studylink://app/github-callback" }
            };

            var content = new FormUrlEncodedContent(values);

            var httpRequest = new HttpRequestMessage(
                HttpMethod.Post,
                "https://github.com/login/oauth/access_token")
            {
                Content = content
            };
            httpRequest.Headers.Accept.Add(
               new MediaTypeWithQualityHeaderValue("application/json"));

            var response = await _httpClient.SendAsync(httpRequest);

            var json = await response.Content.ReadAsStringAsync();

            if (!response.IsSuccessStatusCode)
            {
                throw new Exception(json);
            }
            using var document = JsonDocument.Parse(json);
            string? accessToken = null;
            if (document.RootElement.TryGetProperty("access_token", out var tokenElement))
            {
                accessToken = tokenElement.GetString();
            }
            else
            {
                var error = document.RootElement
                    .GetProperty("error")
                    .GetString();

                throw new Exception($"GitHub OAuth failed: {error}");
            }
            return accessToken;
        }

        public async Task<string?> GetEmailAsync(string accessToken)
        {
            var emailRequest = new HttpRequestMessage(HttpMethod.Get, "https://api.github.com/user/emails");

            emailRequest.Headers.Authorization = new AuthenticationHeaderValue("Bearer", accessToken);

            emailRequest.Headers.UserAgent.ParseAdd("StudyLink");

            emailRequest.Headers.Accept.Add(new MediaTypeWithQualityHeaderValue("application/vnd.github+json"));

            var emailResponse = await _httpClient.SendAsync(emailRequest);

            emailResponse.EnsureSuccessStatusCode();

            var emailJson = await emailResponse.Content.ReadAsStringAsync();

            using var emailDocument = JsonDocument.Parse(emailJson);

            var email = emailDocument
                .RootElement
                .EnumerateArray()
                .FirstOrDefault(x =>
                    x.GetProperty("primary").GetBoolean() &&
                    x.GetProperty("verified").GetBoolean())
                .GetProperty("email")
                .GetString();
            return email;
        }

        public async Task<(string name, string username, string githubId)> GetUserInfoAsync(string accessToken)
        {
            var userRequest = new HttpRequestMessage(HttpMethod.Get, "https://api.github.com/user");
            userRequest.Headers.Authorization = new AuthenticationHeaderValue("Bearer", accessToken);

            userRequest.Headers.UserAgent.ParseAdd("StudyLink");

            userRequest.Headers.Accept.Add(new MediaTypeWithQualityHeaderValue("application/vnd.github+json"));


            var userResponse = await _httpClient.SendAsync(userRequest);

            userResponse.EnsureSuccessStatusCode();

            var userJson = await userResponse.Content.ReadAsStringAsync();

            using var userDocument = JsonDocument.Parse(userJson);

            var root = userDocument.RootElement;

            var name = root
                .GetProperty("name")
                .GetString();

            var username = root
                .GetProperty("login")
                .GetString();

            var githubId = root
                .GetProperty("id")
                .GetInt64();

            return (name ?? string.Empty, username ?? string.Empty, githubId.ToString());
        }
    }
}
