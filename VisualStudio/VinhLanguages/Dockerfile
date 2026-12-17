# Build with VisualStudio/VinhLanguages as the Docker context.
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY VinhLanguages.csproj ./
RUN dotnet restore VinhLanguages.csproj -r linux-x64
COPY . .
RUN dotnet publish VinhLanguages.csproj -c Release -r linux-x64 --no-self-contained \
    --no-restore -o /out -p:UseAppHost=false -p:DebugType=None \
    && test -s /out/SQL/07-PostgresSample.sql && test -s /out/libSkiaSharp.so

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
ENV ASPNETCORE_ENVIRONMENT=Production TZ=Asia/Ho_Chi_Minh
COPY --from=build /out .
USER $APP_UID
EXPOSE 10000
ENTRYPOINT ["dotnet","VinhLanguages.dll"]
