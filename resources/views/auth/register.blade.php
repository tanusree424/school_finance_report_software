<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
        <meta name="csrf-token" content="{{ csrf_token() }}">
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <script src="https://code.jquery.com/jquery-4.0.0.js"
        integrity="sha256-9fsHeVnKBvqh3FB2HYu7g2xseAZ5MlN6Kz/qnkASV8U=" crossorigin="anonymous"></script>

    <title>Document</title>
</head>

<body>

    <body class="flex justify-center items-center min-h-screen bg-gray-100">
        <div class="bg-white w-[400px] p-3 flex flex-col justify-center items-center gap-[15px] shadow-lg rounded">
            <h2 class="text-center font-bold text-xl uppercase text-blue-600">Register</h2>
            <div id="errorBox" class="w-full"></div>

            <form id="registerForm" class="flex w-full flex-col justify-center items-center gap-[10px]">

                <!-- NAME -->
                <input type="text" id="name" class="w-full h-11 px-4 rounded-full border border-gray-300
        bg-white text-gray-700 placeholder-gray-400
        shadow-sm outline-none transition-all duration-200
        focus:border-blue-500 focus:ring-4 focus:ring-blue-100
        hover:border-gray-400" placeholder="ENTER YOUR NAME" />

                <!-- EMAIL -->
                <input type="email" id="email" class="w-full h-11 px-4 rounded-full border border-gray-300
        bg-white text-gray-700 placeholder-gray-400
        shadow-sm outline-none transition-all duration-200
        focus:border-blue-500 focus:ring-4 focus:ring-blue-100
        hover:border-gray-400" placeholder="ENTER YOUR EMAIL" />

                <!-- PASSWORD -->
                <div class="relative w-full">

                    <input id="password" type="password" class="w-full h-11 px-4 pr-12 rounded-full border border-gray-300
            bg-white text-gray-700 placeholder-gray-400
            shadow-sm outline-none transition-all duration-200
            focus:border-blue-500 focus:ring-4 focus:ring-blue-100
            hover:border-gray-400" placeholder="ENTER YOUR PASSWORD" />

                    <button type="button" id="togglePassword" class="absolute right-4 top-1/2 -translate-y-1/2
            text-gray-500 hover:text-blue-600 cursor-pointer">

                        <i class="fa-solid fa-eye"></i>

                    </button>

                </div>

                <!-- CONFIRM PASSWORD -->
                <div class="relative w-full">

                    <input id="confirm_password" type="password" class="w-full h-11 px-4 pr-12 rounded-full border border-gray-300
            bg-white text-gray-700 placeholder-gray-400
            shadow-sm outline-none transition-all duration-200
            focus:border-blue-500 focus:ring-4 focus:ring-blue-100
            hover:border-gray-400" placeholder="CONFIRM YOUR PASSWORD" />

                    <button type="button" id="toggleConfirmPassword" class="absolute right-4 top-1/2 -translate-y-1/2
            text-gray-500 hover:text-blue-600 cursor-pointer">

                        <i class="fa-solid fa-eye"></i>

                    </button>

                </div>

                <!-- BUTTON -->
                <button id="registerBtn" class="w-full h-12 rounded-xl
        bg-gradient-to-r from-blue-500 to-indigo-600
        text-white font-semibold tracking-wide
        shadow-md transition-all duration-300
        hover:scale-[1.02] hover:shadow-xl
        hover:from-blue-600 hover:to-indigo-700
        cursor-pointer active:scale-95">

                    REGISTER

                </button>

            </form>
            <p class="text-gray">Already have An Account? <a href="/login"><small
                        class="text-blue font-bold">Login</small></p></a>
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
            const confirmPasswordInput = document.getElementById('confirm_password');

            const toggleConfirmBtn = document.getElementById('toggleConfirmPassword');

            const confirmIcon = toggleConfirmBtn.querySelector('i');

            toggleConfirmBtn.addEventListener('click', () => {

                if (confirmPasswordInput.type === 'password') {

                    confirmPasswordInput.type = 'text';

                    confirmIcon.classList.remove('fa-eye');

                    confirmIcon.classList.add('fa-eye-slash');

                } else {

                    confirmPasswordInput.type = 'password';

                    confirmIcon.classList.remove('fa-eye-slash');

                    confirmIcon.classList.add('fa-eye');

                }

            });
           $(document).ready(() => {

    $("#registerForm").submit((e) => {

        e.preventDefault();

        $.ajax({

            url: "/api/register",

            type: "POST",

            data: {

                name: $("#name").val(),

                email: $("#email").val(),

                password: $("#password").val(),

                password_confirmation: $("#confirm_password").val()

            },

            headers: {

                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content'),

                'Accept': 'application/json'
            },

            beforeSend: function () {

                $("#registerBtn")
                    .html("Please Wait...")
                    .prop("disabled", true);
            },

            success: function (response) {

                if (response.status) {

                    window.location.href = response.redirect;

                } else {

                    $("#errorBox").html(`
                        <div class="bg-red-100 text-red-600 p-3 rounded-xl">
                            ${response.message}
                        </div>
                    `);
                }
            },

            error: function (xhr) {

                if (xhr.status === 422) {

                    let errors = xhr.responseJSON.errors;

                    let firstError = Object.values(errors)[0][0];

                    $("#errorBox").html(`
                        <div class="bg-red-100 text-red-600 p-3 rounded-xl">
                            ${firstError}
                        </div>
                    `);
                }
            },

            complete: function () {

                $("#registerBtn")
                    .html("REGISTER")
                    .prop("disabled", false);
            }

        });

    });

});
        </script>

    </body>

</html>