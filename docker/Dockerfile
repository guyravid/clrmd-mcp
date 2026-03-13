FROM mcr.microsoft.com/dotnet/runtime:10.0 AS base
ENV APP_UID=1654
USER $APP_UID
WORKDIR /app

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src
COPY ["CLRMd.MCP/CLRMd.MCP.csproj", "CLRMd.MCP/"]
RUN dotnet restore "CLRMd.MCP/CLRMd.MCP.csproj"
COPY . .
WORKDIR "/src/CLRMd.MCP"
RUN dotnet build "./CLRMd.MCP.csproj" -c $BUILD_CONFIGURATION -o /app/build

FROM build AS publish
ARG BUILD_CONFIGURATION=Release
RUN dotnet publish "./CLRMd.MCP.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "CLRMd.MCP.dll"]
