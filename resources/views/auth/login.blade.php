<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>Login</title>

    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>

    <script src="https://code.jquery.com/jquery-4.0.0.js"></script>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>

<body class="flex justify-center items-center min-h-screen bg-gray-100">

    <div class="bg-white w-[400px] p-6 flex flex-col justify-center items-center gap-5 shadow-xl rounded-2xl">

        <h2 class="text-center font-bold text-2xl uppercase text-blue-600">
            Login
        </h2>

        <form id="loginForm" class="flex w-full flex-col gap-4">

            <!-- EMAIL -->
            <input type="email" name="email" id="email" class="w-full h-11 px-4 rounded-full border border-gray-300
                bg-white text-gray-700 placeholder-gray-400
                shadow-sm outline-none transition-all duration-200
                focus:border-blue-500 focus:ring-4 focus:ring-blue-100
                hover:border-gray-400" placeholder="ENTER YOUR EMAIL" />

            <!-- PASSWORD -->
            <div class="relative w-full">

                <input id="password" type="password" name="password" class="w-full h-11 px-4 pr-12 rounded-full border border-gray-300
                    bg-white text-gray-700 placeholder-gray-400
                    shadow-sm outline-none transition-all duration-200
                    focus:border-blue-500 focus:ring-4 focus:ring-blue-100
                    hover:border-gray-400" placeholder="ENTER YOUR PASSWORD" />

                <!-- Eye Icon -->
                <button type="button" id="togglePassword"
                    class="absolute right-4 top-1/2 -translate-y-1/2 text-gray-500 hover:text-blue-600 cursor-pointer">

                    <i class="fa-solid fa-eye"></i>

                </button>

            </div>

            <!-- BUTTON -->
            <button id="loginBtn" class="w-full h-12 rounded-xl
                bg-gradient-to-r from-blue-500 to-indigo-600
                text-white font-semibold tracking-wide
                shadow-md transition-all duration-300
                hover:scale-[1.02] hover:shadow-xl
                hover:from-blue-600 hover:to-indigo-700
                cursor-pointer active:scale-95">

                SUBMIT

            </button>

        </form>

        <p class="text-gray-500 text-sm">
            Don't have an account?
            <a href="/register" class="text-blue-600 font-bold">
                Register
            </a>
        </p>

    </div>

    <script>

        const passwordInput = document.getElementById('password');
        const toggleBtn = document.getElementById('togglePassword');
        const icon = toggleBtn.querySelector('i');

        toggleBtn.addEventListener('click', () => {

            if (passwordInput.type === 'password') {

                passwordInput.type = 'text';

                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');

            } else {

                passwordInput.type = 'password';

                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }

        });
        $(document).ready(() => {

            $("#loginForm").submit((e) => {

                e.preventDefault();

                const email = $("#email").val();
                const password = $("#password").val();

                $.ajax({

    url: "/api/login",

    type: "POST",

    data: {
        email: email,
        password: password
    },

    headers: {

        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content'),

        'Accept': 'application/json'
    },

    beforeSend: function () {

        $("#loginBtn")
            .html("Please Wait...")
            .prop("disabled", true);

    },

    success: function (response) {

        if (response.status) {

            window.location.href = response.redirect;

        } else {

            alert(response.message);
        }
    },

    error: function (xhr) {

        console.log(xhr.responseJSON);

        if (xhr.status === 422) {

            let errors = xhr.responseJSON.errors;

            let firstError = Object.values(errors)[0][0];

            alert(firstError);

        } else {

            alert(xhr.responseJSON.message);
        }
    },

    complete: function () {

        $("#loginBtn")
            .html("SUBMIT")
            .prop("disabled", false);

    }

});

            });

        });


    </script>

</body>

</html>