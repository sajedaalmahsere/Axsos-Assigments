import { useState } from "react";

const BoxGenerator = () => {
  const [color, setColor] = useState("");
  const [size, setSize] = useState("");
  const [boxes, setBoxes] = useState([]);

  const addBox = (e) => {
    e.preventDefault();

    const newBox = {
      color: color,
      size: size,
    };
    setBoxes([...boxes, newBox]);

    setColor("");
    setSize("");
  };

  return (
    <div>
      <h1>Box Generator</h1>
      <form onSubmit={addBox}>
        <label>Color:</label>
        <input
          type="text"
          value={color}
          onChange={(e) => setColor(e.target.value)}
        />

        <label>Size:</label>
        <input
          type="number"
          value={size}
          onChange={(e) => setSize(e.target.value)}
        />

        <button type="submit">Add Box</button>
      </form>
      {boxes.map((box, index) => (
        <div
          key={index}
          style={{
            backgroundColor: box.color,
            width: `${box.size}px`,
            height: `${box.size}px`,
          }}
        ></div>
      ))}
    </div>
  );
};

export default BoxGenerator;