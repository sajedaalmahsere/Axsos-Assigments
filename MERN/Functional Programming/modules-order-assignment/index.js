import dayjs from "dayjs";
import order from "./data.js";
import { calculateOrderTotal } from "./utils.js";

const formattedDate = dayjs(order.createdAt).format("MMMM D, YYYY");

console.log(`Order ${order.id}`);
console.log(`Created: ${formattedDate}`);
console.log(`Total: $${calculateOrderTotal(order.items)}`);