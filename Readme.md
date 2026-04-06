## Task 1
""" Part 1

## Given code
@app.route('/api/products', methods=['POST'])
def create_product():
    data = request.json
    
    # Create new product
    product = Product(
        name=data['name'],
        sku=data['sku'],
        price=data['price'],
        warehouse_id=data['warehouse_id']
    )
    
    db.session.add(product)
    db.session.commit()
    
    # Update inventory count
    inventory = Inventory(
        product_id=product.id,
        warehouse_id=data['warehouse_id'],
        quantity=data['initial_quantity']
    )
    
    db.session.add(inventory)
    db.session.commit()
    
    return {"message": "Product created", "product_id": product.id}


### issue identified
1. No input validation  
   --- Code assumes all fields exist in request

2. Multiple commits (bad handling)  
   --- If second commit fails → data will be inconsistent

3. No error handling  
   --- App may or can crash when it get bad input or DB error

4. Price not handled as decimal  
   --- Can cause precision issues an prices can be in decimal or precise values

### Impact of above issues


1. Missing fields → server crashes

2. Partial data saved leading to → broken system

3. No error handling → user experience will be poor

4. Price precision issues → financial inaccuracies will occur

### fixex
from decimal import Decimal

@app.route('/api/products', methods=['POST'])
def create_product():
    data = request.get_json()

    try:
        # 1. Input validation
        required_fields = ['name', 'sku', 'price', 'warehouse_id', 'initial_quantity']
        for field in required_fields:
            if field not in data:
                return {"error": f"{field} is required"}, 400

        # 2. Handle price as decimal
        price = Decimal(str(data['price']))

        # 3. Create product
        product = Product(
            name=data['name'],
            sku=data['sku'],
            price=price,
            warehouse_id=data['warehouse_id']
        )

        db.session.add(product)
        db.session.flush()  # you will get product.id without committing

        # 4. Create inventory
        inventory = Inventory(
            product_id=product.id,
            warehouse_id=data['warehouse_id'],
            quantity=data['initial_quantity']
        )

        db.session.add(inventory)

        # 5. One and  Single commit (will fix multiple commits issue)
        db.session.commit()

        return {"message": "Product created", "product_id": product.id}, 201

    except Exception as e:
        # 6. Error handling with rollback
        db.session.rollback()
        return {"error": str(e)}, 500

### fixex explanation
1. Added input validation to prevent crashes
2. Replaced multiple commits with single transaction
3.  Added try-catch with rollback for error handling
4. Used Decimal for price to avoid precision issues






## part 2
--1, Companies
CREATE TABLE companies (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

--2. Warehouses
CREATE TABLE warehouses (
    id INT PRIMARY KEY,
    company_id INT,
    name VARCHAR(100)
);

--3. Products
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    sku VARCHAR(50),
    price FLOAT
);

--4.. Inventory
CREATE TABLE inventory (
    id INT PRIMARY KEY,
    product_id INT,
    warehouse_id INT,
    quantity INT
);

--5. Suppliers
CREATE TABLE suppliers (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

## explanaitons 
"""


---Created basic tables for company, warehouse, product, inventory and supplier  
-- Inventory table is used to store product quantity in warehouses  