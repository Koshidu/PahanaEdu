<!DOCTYPE html>
<html>
<head>
    <title>Add Item | Bookshop</title>
    <script>
        function addItem(event) {
            event.preventDefault();
            var category = document.getElementById("category").value;
            var name = document.getElementById("name").value.trim();
            var price = document.getElementById("price").value.trim();
            var quantity = document.getElementById("quantity").value.trim();

            // Validation
            if (!category || !name || !price || !quantity) {
                alert("All fields are required!");
                return;
            }
            if (isNaN(price) || parseFloat(price) <= 0) {
                alert("Price must be a positive number!");
                return;
            }
            if (isNaN(quantity) || parseInt(quantity) <= 0) {
                alert("Quantity must be a positive integer!");
                return;
            }

            fetch("http://localhost:8080/bookshop_backend/api/items", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    category: category,
                    name: name,
                    pricePerUnit: price,
                    quantity: quantity
                })
            })
            .then(res => res.json())
            .then(data => {
                alert(data.message);
                document.getElementById("itemForm").reset();
            })
            .catch(() => {
                alert("Error adding item. Please try again.");
            });
        }
    </script>
</head>
<body>
    <h2>Add Item</h2>
    <form id="itemForm" onsubmit="addItem(event)">
        <label>Category:
            <select id="category" name="category" required>
                <option value="">Select category</option>
                <option value="stationary">Stationary</option>
                <option value="books">Books</option>
                <option value="other">Other</option>
            </select>
        </label><br/><br/>
        <label>Item Name: <input type="text" id="name" name="name" required /></label><br/><br/>
        <label>Price per Unit: <input type="number" id="price" name="price" step="0.01" min="0.01" required /></label><br/><br/>
        <label>Quantity: <input type="number" id="quantity" name="quantity" min="1" required /></label><br/><br/>
        <button type="submit">Add Item</button>
    </form>
    <br>
    <a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>