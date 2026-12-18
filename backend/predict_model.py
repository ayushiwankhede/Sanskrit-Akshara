
import numpy as np
import tensorflow as tf
from PIL import Image
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent

MODEL_PATH = BASE_DIR / "models" / "sanskrit_cnn.keras"
CLASS_PATH = BASE_DIR / "class_names.json"

# Load trained model
model = tf.keras.models.load_model(MODEL_PATH)

# Load class names
import json

with open(CLASS_PATH, "r", encoding="utf-8") as file:
    class_names = json.load(file)


def predict_character(image_path):
    # Open and preprocess image
    image = Image.open(image_path).convert("L")
    image = image.resize((64, 64))

    image_array = np.array(image, dtype=np.float32)
    image_array = np.expand_dims(image_array, axis=-1)
    image_array = np.expand_dims(image_array, axis=0)

    # Predict
    predictions = model.predict(image_array, verbose=0)[0]

    # Get top 3 predictions
    top_indices = np.argsort(predictions)[-3:][::-1]

    print("\nPrediction Results")
    print("-" * 35)

    for rank, index in enumerate(top_indices, start=1):
        label = class_names[index]
        confidence = predictions[index] * 100

        print(f"{rank}. {label}: {confidence:.2f}%")


if __name__ == "__main__":
    image_path = input("Enter the image path: ").strip().strip('"')
    predict_character(image_path)
