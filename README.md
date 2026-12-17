EX-6 Design of a Standard Calculator

AIM:

To design a web application for a standard calculator with minimum five operations using JavaScript.

AIM:
To design a web application for a standard calculator with minimum of five operations using JavaScript.

DESIGN STEPS:

Step 1:
Clone the github repository.

Step 2:
Change settings.py file to allow request from all hosts.

Step 3:
Use CSS to create attractive colors.

Step 4:
Write a JavaScript program to implement five different operations.

Step 5:
Validate the HTML and CSS code.

Step 6:
Publish the website in Localhost.

PROGRAM :

<!DOCTYPE html>
<html>
<head>
    <title>Simple Calculator</title>
    <style>
        body {
            font-family: Arial;
            text-align: center;
            margin-top: 50px;
        }

        .calculator {
            width: 250px;
            margin: auto;
            padding: 20px;
            background: lightgray;
            border-radius: 10px;
        }

        input {
            width: 95%;
            height: 40px;
            font-size: 22px;
            margin-bottom: 10px;
            text-align: right;
        }

        button {
            width: 50px;
            height: 45px;
            margin: 3px;
            font-size: 18px;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="calculator">
    <h2>Calculator</h2>

    <input type="text" id="display" value="0" readonly>

    <br>

    <button onclick="press('7')">7</button>
    <button onclick="press('8')">8</button>
    <button onclick="press('9')">9</button>
    <button onclick="press('/')">/</button>

    <br>

    <button onclick="press('4')">4</button>
    <button onclick="press('5')">5</button>
    <button onclick="press('6')">6</button>
    <button onclick="press('*')">*</button>

    <br>

    <button onclick="press('1')">1</button>
    <button onclick="press('2')">2</button>
    <button onclick="press('3')">3</button>
    <button onclick="press('-')">-</button>

    <br>

    <button onclick="press('0')">0</button>
    <button onclick="press('.')">.</button>
    <button onclick="calculate()">=</button>
    <button onclick="press('+')">+</button>

    <br>

    <button onclick="clearDisplay()">C</button>
</div>

<script>
    let display = document.getElementById("display");
    let expression = "";

    function press(value) {
        expression += value;
        display.value = expression;
    }

    function calculate() {
        try {
            if (!/^[0-9+\-*/.() ]+$/.test(expression)) {
                throw new Error("Invalid");
            }

            let result = Function('"use strict"; return (' + expression + ')')();

            if (!Number.isFinite(result)) {
                throw new Error("Invalid");
            }

            display.value = result;
            expression = String(result);
        }
        catch {
            display.value = "Error";
            expression = "";
        }
    }

    function clearDisplay() {
        expression = "";
        display.value = "0";
    }
</script>

</body>
</html>

OUTPUT:
<img width="1897" height="1022" alt="image" src="https://github.com/user-attachments/assets/390074e2-9abc-4b4b-8432-f0d35166d042" />

RESULT:
The program for designing a standard calculator using HTML, CSS, and JavaScript is executed successfully.
