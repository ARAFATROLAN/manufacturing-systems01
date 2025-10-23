import { useEffect, useState } from 'react';

function ProductionTable({ orders }) {
  return (
    <table className="table table-striped">
      <thead>
        <tr>
          <th>ID</th>
          <th>Product</th>
          <th>Quantity</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        {orders.map(order => (
          <tr key={order.id}>
            <td>{order.id}</td>
            <td>{order.product_id}</td>
            <td>{order.quantity}</td>
            <td>{order.status}</td>
          </tr>
        ))}
      </tbody>
    </table>
  );
}

function ProductionOrders() {
  const [orders, setOrders] = useState([]);

  useEffect(() => {
    fetch('http://localhost/manufacturing-systems01/backend/api/orders.php')
      .then(res => res.json())
      .then(data => setOrders(data));
  }, []);

  return (
    <div className="container mt-4">
      <h2>Production Orders</h2>
      <ProductionTable orders={orders} />
    </div>
  );
}

export default ProductionOrders;