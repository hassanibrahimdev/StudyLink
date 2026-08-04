using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using StudyLink.Api.Middleware;
using StudyLink.Application.Interfaces.Repositories.ClassRepositories;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Application.Services;
using StudyLink.Domain.Interfaces.Repositories.AuthRepository;
using StudyLink.Domain.Interfaces.Services;
using StudyLink.Infrastructure.Persistence;
using StudyLink.Infrastructure.Repositories;
using StudyLink.Infrastructure.Services;
using StudyLink.Infrastructure.Settings;
using System.Text;
var builder = WebApplication.CreateBuilder(args);

// Add services to the container.

builder.Services.AddControllers();
// Learn more about configuring OpenAPI at https://aka.ms/aspnet/openapi
builder.Services.AddOpenApi();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

builder.Services.AddCors(options =>
{
    options.AddPolicy("FlutterWeb", policy =>
    {
        policy
            .WithOrigins(
                "http://localhost:5000",
                "http://localhost:51019"
            )
            .AllowAnyMethod()
            .AllowAnyHeader();
    });
});


builder.Services.AddDbContext<StudyLinkDbContext>(options =>
    options.UseNpgsql(builder.Configuration.GetConnectionString("DefaultConnection"), opt =>
    opt.EnableRetryOnFailure()));

builder.Services.AddAuthentication("Bearer")
    .AddJwtBearer("Bearer", options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuerSigningKey = true,
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(builder.Configuration["Jwt:Key"])),
            ValidateIssuer = true,
            ValidIssuer = builder.Configuration["Jwt:Issuer"],
            ValidateAudience = true,
            ValidAudience = builder.Configuration["Jwt:Audience"],
            ValidateLifetime = true,
            ClockSkew = TimeSpan.Zero
        };
    });


builder.Services.AddHttpContextAccessor();
builder.Services.Configure<ForwardedHeadersOptions>(options =>
{
    options.ForwardedHeaders =
        Microsoft.AspNetCore.HttpOverrides.ForwardedHeaders.XForwardedFor |
        Microsoft.AspNetCore.HttpOverrides.ForwardedHeaders.XForwardedProto;
});


builder.Services.AddScoped<IAuthService, AuthService>();
builder.Services.AddScoped<IClassService, ClassService>();


builder.Services.AddScoped<IUserRepository, UserRepository>();
builder.Services.AddScoped<IVerifyEmailRepository, VerifyEmailRepository>();
builder.Services.AddScoped<IUserSessionRepository, UserSessionRepository>();
builder.Services.AddScoped<IClassRepository, ClassRepository>();
builder.Services.AddScoped<IClassMemberRepository, ClassMemberRepository>();
builder.Services.AddScoped<IJoinRequestRepository, JoinRequestRepository>();
builder.Services.AddScoped<IUnitOfWork, UnitOfWork>();
builder.Services.AddScoped<IContentCategoryRepository,ContentCategoryRepository>();


builder.Services.Configure<EmailSettings>(builder.Configuration.GetSection("EmailSettings"));
builder.Services.AddHttpClient<IAuthService, AuthService>();


builder.Services.AddScoped<IEmailService, EmailService>();
builder.Services.AddScoped<ITokenService, TokenService>();
builder.Services.AddScoped<IGoogleService, GoogleService>();
builder.Services.AddScoped<IGithubService, GithubService>();


var app = builder.Build();

app.UseMiddleware<ExceptionMiddleware>();


// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
    app.MapOpenApi();
}
app.UseForwardedHeaders();


app.UseHttpsRedirection();

app.UseCors("FlutterWeb");
app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

app.Run();
