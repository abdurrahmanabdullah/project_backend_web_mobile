{{-- Swagger UI. Its files are in public/swagger, so it also works without internet. --}}
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ config('app.name') }} API</title>
    <link rel="stylesheet" href="{{ asset('swagger/swagger-ui.css') }}">
</head>
<body style="margin: 0">
    <div id="swagger"></div>
    <script src="{{ asset('swagger/swagger-ui-bundle.js') }}"></script>
    <script>
        const ui = SwaggerUIBundle({
            url: @js(url('api/openapi.json')),
            dom_id: '#swagger',
            docExpansion: 'none',
            filter: true,
            tryItOutEnabled: true,
            persistAuthorization: true,
            displayRequestDuration: true,
            defaultModelsExpandDepth: -1,
            // Logging in here also fills in "Authorize"
            responseInterceptor(response) {
                if (response.ok && response.url.endsWith('/auth/login')) {
                    ui.preauthorizeApiKey('http', JSON.parse(response.text).tokens.accessToken);
                }
                return response;
            },
        });
    </script>
</body>
</html>
