<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment - ShopEase</title>
<style>
    /* ===== Global Styles ===== */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #000000, #1a1a1a, #2c2c2c);
        margin: 0;
        padding: 0;
        color: #fff;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .payment-container {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(15px);
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.6);
        width: 400px;
        text-align: center;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .payment-container h1 {
        margin-bottom: 20px;
        color: #ffd93d;
    }

    /* ===== Payment Methods ===== */
    .payment-options {
        display: grid;
        gap: 15px;
        margin-bottom: 25px;
    }

    .payment-option {
        display: flex;
        align-items: center;
        justify-content: space-between;
        background: rgba(255,255,255,0.08);
        padding: 12px 15px;
        border-radius: 10px;
        cursor: pointer;
        transition: all 0.3s ease;
        border: 2px solid transparent;
    }

    .payment-option:hover {
        background: rgba(255,255,255,0.15);
    }

    .payment-option.active {
        border: 2px solid #ffd93d;
        background: rgba(255,255,255,0.2);
    }

    .payment-option img {
        width: 35px;
        height: 35px;
    }

    /* ===== Card Details Form ===== */
    .card-details {
        display: none;
        margin-top: 15px;
        text-align: left;
        animation: slideDown 0.5s ease-in-out;
    }

    @keyframes slideDown {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .card-details input {
        width: 100%;
        padding: 10px;
        margin-bottom: 12px;
        border-radius: 8px;
        border: none;
        background: rgba(255,255,255,0.2);
        color: white;
        font-size: 0.9em;
    }

    .card-details input::placeholder {
        color: #ddd;
    }

    /* ===== Pay Button ===== */
    .pay-btn {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 50px;
        background: linear-gradient(to right, #ff6b6b, #ff4757);
        color: white;
        font-size: 1em;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 20px;
    }

    .pay-btn:hover {
        background: linear-gradient(to right, #ff4757, #ff2e63);
        transform: scale(1.05);
    }

    /* ===== Back Link ===== */
    .back-link {
        display: block;
        margin-top: 15px;
        color: #ffd93d;
        text-decoration: none;
        font-size: 0.9em;
    }

    .back-link:hover {
        color: white;
    }
</style>
</head>
<body>

<div class="payment-container">
    <h1>Choose Payment Method</h1>

    <div class="payment-options">
        <div class="payment-option" onclick="selectPayment('phonepe')">
            <span>PhonePe</span>
            <img src="images/phonepe.png" alt="PhonePe">
        </div>
        <div class="payment-option" onclick="selectPayment('googlepay')">
            <span>Google Pay</span>
            <img src="images/googlepay.png" alt="Google Pay">
        </div>
        <div class="payment-option" onclick="selectPayment('card')">
            <span>Credit/Debit Card</span>
            <img src="images/card.png" alt="Card">
        </div>
        <div class="payment-option" onclick="selectPayment('cod')">
            <span>Cash on Delivery</span>
            <img src="images/cash.png" alt="Cash on Delivery">
        </div>
    </div>

    <!-- Card Details Section -->
    <div class="card-details" id="card-details">
        <input type="text" id="card-number" placeholder="Card Number" maxlength="16">
        <input type="text" id="expiry-date" placeholder="MM/YY">
        <input type="password" id="cvv" placeholder="CVV" maxlength="3">
    </div>

    <button class="pay-btn" onclick="processPayment()">Pay Now</button>
    <a href="checkout.jsp" class="back-link">← Back to Checkout</a>
</div>

<script>
    let selectedMethod = null;

    function selectPayment(method) {
        selectedMethod = method;
        document.querySelectorAll('.payment-option').forEach(option => {
            option.classList.remove('active');
        });
        event.currentTarget.classList.add('active');

        // Show card form if "card" is selected
        const cardDetails = document.getElementById("card-details");
        if (method === "card") {
            cardDetails.style.display = "block";
        } else {
            cardDetails.style.display = "none";
        }
    }

    function processPayment() {
        if (!selectedMethod) {
            alert("Please select a payment method.");
            return;
        }

        if (selectedMethod === "card") {
            const cardNumber = document.getElementById("card-number").value.trim();
            const expiryDate = document.getElementById("expiry-date").value.trim();
            const cvv = document.getElementById("cvv").value.trim();

            if (!cardNumber || !expiryDate || !cvv) {
                alert("Please fill all card details.");
                return;
            }

            if (cardNumber.length !== 16) {
                alert("Card number must be 16 digits.");
                return;
            }
        }

        // Redirect to success page
        window.location.href = "payment-success.jsp?method=" + selectedMethod;
    }
</script>

</body>
</html>
