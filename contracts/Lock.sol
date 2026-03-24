// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FarmerMarket {

    struct Product {
        uint id;
        address farmer;
        string name;
        uint quantity;
        uint price;
        bool isAvailable;
    }

    struct Order {
        uint id;
        uint productId;
        address buyer;
        uint quantity;
        uint timestamp;
    }

    uint public productCount;
    uint public orderCount;

    mapping(uint => Product) public products;
    mapping(uint => Order) public orders;

    // 🔹 EVENTS (VERY IMPORTANT for frontend)
    event ProductListed(uint productId, address farmer);
    event OrderPlaced(uint orderId, uint productId, address buyer);

    // 🌾 Farmer lists product
    function listProduct(
        string memory name,
        uint quantity,
        uint price
    ) public {
        productCount++;

        products[productCount] = Product(
            productCount,
            msg.sender,
            name,
            quantity,
            price,
            true
        );

        emit ProductListed(productCount, msg.sender);
    }

    // 🛒 Customer places order
    function placeOrder(uint productId, uint quantity) public {
        Product storage product = products[productId];

        require(product.isAvailable, "Not available");
        require(product.quantity >= quantity, "Not enough stock");

        product.quantity -= quantity;

        if (product.quantity == 0) {
            product.isAvailable = false;
        }

        orderCount++;

        orders[orderCount] = Order(
            orderCount,
            productId,
            msg.sender,
            quantity,
            block.timestamp
        );

        emit OrderPlaced(orderCount, productId, msg.sender);
    }

    // 📊 View all products
    function getProduct(uint productId) public view returns (Product memory) {
        return products[productId];
    }

    // 📦 View order
    function getOrder(uint orderId) public view returns (Order memory) {
        return orders[orderId];
    }
}