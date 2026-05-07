# «” Œœ„ SDK ··»‰«¡
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# «‰”Œ ﬂ· «·„‘«—Ì⁄ ›Ì «·”Ì«ﬁ
COPY ["Gharsah_project_API/Gharsah_project_API.csproj", "Gharsah_project_API/"]
COPY ["GharsaBusinessLayer/GharsaBusinessLayer.csproj", "GharsaBusinessLayer/"]
COPY ["GharsahDataAccess/GharsahDataAccess.csproj", "GharsahDataAccess/"]

# «” ⁄«œ… «·Õ“„
RUN dotnet restore "Gharsah_project_API/Gharsah_project_API.csproj"

# «‰”Œ »«ﬁÌ «·„·›« 
COPY . .

# «·»‰«¡ Ê«·‰‘—
RUN dotnet publish "Gharsah_project_API/Gharsah_project_API.csproj" -c Release -o /app/publish

# „—Õ·… Runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "Gharsah_project_API.dll"]
