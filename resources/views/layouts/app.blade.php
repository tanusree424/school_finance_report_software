<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8" />

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>SchoolERP</title>

    @include('partials.styles')

</head>

<body>

    <div class="layout">

        @include('partials.sidebar')

        <div class="overlay" id="overlay"></div>

        <main class="main" id="main">

            @include('partials.navbar')

            @yield('content')

        </main>

    </div>

    @include('partials.scripts')

</body>

</html>