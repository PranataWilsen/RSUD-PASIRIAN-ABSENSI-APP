<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login Absen</title>
    <link rel="stylesheet" href="{{ asset('assets/login/css/style.css') }}" />
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: sans-serif;
        }

        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border: 1px solid transparent;
            border-radius: 4px;
            animation: slideIn 0.5s ease-out;
        }

        .alert-danger {
            color: #721c24;
            background-color: #f8d7da;
            border-color: #f5c6cb;
        }

        @keyframes slideIn {
            from {
                transform: translateY(-20px);
                opacity: 0;
            }

            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        /* Center logo */
        .logo-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 15px;
        }

        .logo-wrapper img {
            max-width: 160px;
            height: auto;
        }

        /* Center carousel image */
        .carousel .images-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .carousel .images-wrapper img {
            max-width: 250px;
            height: auto;
        }
    </style>
</head>

<body>
    <main>
        <div class="box">
            <div class="inner-box">
                <div class="forms-wrap">
                    <form id="formAuthentication" class="mb-3" action="{{ route('login') }}" method="POST">
                        @csrf
                        <div class="logo-wrapper">
                            <img src="{{ asset('assets/login/images/logoweb-1.png') }}" alt="easyclass" />
                        </div>

                        
                        @if (session('error'))
                            <div class="alert alert-danger">
                                {{ session('error') }}
                            </div>
                        @endif

                        @if ($errors->any())
                            <div class="alert alert-danger">
                                @foreach ($errors->all() as $error)
                                    {{ $error }}<br>
                                @endforeach
                            </div>
                        @endif

                        <div class="actual-form">
                            <div class="input-wrap">
                                <input type="text" minlength="4"
                                    class="input-field @error('id_user') is-invalid @enderror"
                                    name="id_user"
                                    value="{{ old('id_user') }}"
                                    autocomplete="off"
                                    placeholder="NIP" required />
                            </div>

                            <div class="input-wrap">
                                <input type="password" minlength="4"
                                    name="password"
                                    class="input-field @error('password') is-invalid @enderror"
                                    autocomplete="off"
                                    placeholder="Password" required />
                            </div>

                            <div class="checkbox-wrap">
                                <input type="checkbox" id="remember" name="remember" style="margin-right: 8px; width: 16px; height: 16px;">
                                <label for="remember" style="color: #666; font-size: 14px; cursor: pointer; margin-left: 20px;">Remember Me</label>
                            </div>

                            <input type="submit" value="Sign In" class="sign-btn" />
                        </div>
                    </form>
                </div>
                <div class="carousel">
                    <div class="text-slider">
                        <div class="text-wrap">
                            <div class="text-group" style="text-align:center;">
                                <h6>Developer: Laroza Arifianti Ramadhani<br>© 2025 RSUD Pasirian.</h6> 
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Javascript file -->
    <script src="{{ asset('assets/login/script/app.js') }}"></script>
</body>
</html>
