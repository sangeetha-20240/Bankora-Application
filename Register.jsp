<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>BANKORA - Register</title>

    <!-- Bootstrap CSS -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">


    <style>

        /* =========================
           GENERAL
        ========================= */

        body {

            margin: 0;

            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            background: #f5f7fb;

            color: #212529;

        }


        /* =========================
           NAVBAR
        ========================= */

        .navbar {

            background: #263c78;

            padding: 16px 0;

        }


        .navbar-brand {

            font-size: 23px;

            font-weight: 700;

            color: #ffffff;

            letter-spacing: 1px;

        }


        .navbar-brand:hover {

            color: #ffffff;

        }


        .nav-link {

            color: #ffffff;

            margin-left: 20px;

            font-size: 14px;

        }


        .nav-link:hover {

            color: #dce4ff;

        }


        /* =========================
           MAIN SECTION
        ========================= */

        .register-section {

            min-height: 85vh;

            display: flex;

            align-items: center;

            padding: 50px 0;

        }


        /* =========================
           REGISTER CARD
        ========================= */

        .register-card {

            background: #ffffff;

            max-width: 500px;

            margin: auto;

            padding: 35px 40px;

            border-radius: 10px;

            border:
                1px solid #e1e5eb;

            box-shadow:
                0 8px 25px
                rgba(0,0,0,0.06);

        }


        /* =========================
           TITLE
        ========================= */

        .register-title {

            text-align: center;

            margin-bottom: 8px;

            color: #263c78;

            font-weight: 700;

        }


        .register-subtitle {

            text-align: center;

            color: #777;

            font-size: 14px;

            margin-bottom: 30px;

        }


        /* =========================
           LABELS
        ========================= */

        .form-label {

            font-size: 14px;

            font-weight: 600;

            color: #333;

        }


        /* =========================
           INPUTS
        ========================= */

        .form-control {

            height: 45px;

            border:
                1px solid #d6dbe3;

            border-radius: 6px;

            font-size: 14px;

        }


        .form-control:focus {

            border-color: #263c78;

            box-shadow:
                0 0 0 0.15rem
                rgba(38,60,120,0.15);

        }


        /* =========================
           REGISTER BUTTON
        ========================= */

        .register-btn {

            width: 100%;

            height: 45px;

            border: none;

            border-radius: 6px;

            background: #263c78;

            color: white;

            font-size: 15px;

            font-weight: 600;

        }


        .register-btn:hover {

            background: #1d3064;

        }


        /* =========================
           LOGIN TEXT
        ========================= */

        .login-text {

            text-align: center;

            margin-top: 20px;

            font-size: 14px;

            color: #777;

        }


        .login-text a {

            color: #263c78;

            font-weight: 600;

            text-decoration: none;

        }


        .login-text a:hover {

            text-decoration: underline;

        }


        /* =========================
           FOOTER
        ========================= */

        footer {

            background: #263c78;

            color: #ffffff;

            text-align: center;

            padding: 18px 0;

            font-size: 13px;

        }


        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 576px) {

            .register-card {

                margin: 0 15px;

                padding: 30px 25px;

            }

            .navbar-nav {

                margin-top: 10px;

            }

        }

    </style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="container">

        <a class="navbar-brand"
           href="index.jsp">

            BANKORA

        </a>


        

            <a class="nav-link"
               href="login.jsp">

                Login

            </a>

        </div>

    </div>

</nav>



<!-- ================= REGISTER SECTION ================= -->

<section class="register-section">

    <div class="container">

        <div class="register-card">


            <h2 class="register-title">

                Create Account

            </h2>


            <p class="register-subtitle">

                Register to continue with Bankora

            </p>


            <form action="RegisterController"
                  method="post">


                <!-- FULL NAME -->

                <div class="mb-3">

                    <label
                        for="fullname"
                        class="form-label">

                        Full Name

                    </label>

                    <input
                        type="text"
                        class="form-control"
                       
                        name="fullname"
                        placeholder="Enter your full name"
                        required>

                </div>


                <!-- EMAIL -->

                <div class="mb-3">

                    <label
                        for="email"
                        class="form-label">

                        Email

                    </label>

                    <input
                        type="email"
                        class="form-control"
                       
                        name="email"
                        placeholder="Enter your email"
                        required>

                </div>


                <!-- PASSWORD -->

                <div class="mb-3">

                    <label
                        for="password"
                        class="form-label">

                        Password

                    </label>

                    <input
                        type="password"
                        class="form-control"
                        id="password"
                        name="password"
                        placeholder="Enter your password"
                        required>

                </div>


              
                <div class="mb-5">

                    <label
                        for="role"
                        class="form-label">

                        Role

                    </label>

                    <input
                        type="text"
                        class="form-control"
                       
                        name="role"
                        placeholder="enter the role"
                        required>

                </div>
                


                <!-- BUTTON -->

                <button
                    type="submit"
                    class="register-btn">

                    Register

                </button>


            </form>


            <!-- LOGIN -->

            <div class="login-text">

                Already have an account?

                <a href="Login.jsp">
                    Login
                </a>

            </div>


        </div>

    </div>

</section>



<!-- ================= FOOTER ================= -->

<footer>

    © 2026 BANKORA. All Rights Reserved.

</footer>


</body>

</html>