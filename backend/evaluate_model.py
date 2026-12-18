
import json
import numpy as np
import tensorflow as tf
import matplotlib.pyplot as plt

from pathlib import Path
from sklearn.metrics import (
    classification_report,
    confusion_matrix,
    ConfusionMatrixDisplay,
    accuracy_score
)

# =====================================
# 1. PATHS
# =====================================

BASE_DIR = Path(__file__).resolve().parent

DATASET_DIR = Path(
    r"C:\Users\Acer\Downloads\archive (3)\DevanagariHandwrittenCharacterDataset"
)

TEST_DIR = DATASET_DIR / "Test"
MODEL_PATH = BASE_DIR / "models" / "sanskrit_cnn.keras"
RESULTS_DIR = BASE_DIR / "results"

RESULTS_DIR.mkdir(exist_ok=True)

IMG_SIZE = (64, 64)
BATCH_SIZE = 64

# =====================================
# 2. LOAD MODEL
# =====================================

print("\nLoading trained CNN model...")

model = tf.keras.models.load_model(
    MODEL_PATH
)

with open(
    BASE_DIR / "class_names.json",
    "r",
    encoding="utf-8"
) as f:
    all_classes = json.load(f)

print("Model loaded successfully!")
print("Total model classes:", len(all_classes))

# =====================================
# 3. LOAD TEST DATASET
# =====================================

print("\nLoading independent test dataset...")

test_ds = tf.keras.utils.image_dataset_from_directory(
    TEST_DIR,
    labels="inferred",
    label_mode="int",
    color_mode="grayscale",
    image_size=IMG_SIZE,
    batch_size=BATCH_SIZE,
    shuffle=False
)

test_classes = test_ds.class_names

print("\nTest classes:", len(test_classes))

# =====================================
# 4. MAP TEST LABELS TO MODEL LABELS
# =====================================

class_to_index = {
    name: index
    for index, name in enumerate(all_classes)
}

missing_classes = [
    name for name in test_classes
    if name not in class_to_index
]

if missing_classes:
    raise ValueError(
        f"Test classes missing from model: {missing_classes}"
    )

print("\nMapping test labels...")

# =====================================
# 5. GENERATE PREDICTIONS
# =====================================

print("\nPredicting test images...")

predictions = model.predict(
    test_ds,
    verbose=1
)

y_pred = np.argmax(
    predictions,
    axis=1
)

# Collect test labels
local_labels = np.concatenate([
    labels.numpy()
    for _, labels in test_ds
])

# Convert local test labels into model label indices
y_true = np.array([
    class_to_index[test_classes[label]]
    for label in local_labels
])

# =====================================
# 6. EVALUATE
# =====================================

accuracy = accuracy_score(
    y_true,
    y_pred
)

print("\n========== TEST RESULTS ==========")

print(
    f"\nTest Accuracy: {accuracy * 100:.2f}%"
)

# Classification report for all 20 test classes.
# If the model predicts another class, it is counted
# as an incorrect prediction.

print("\nClassification Report:\n")

report = classification_report(
    y_true,
    y_pred,
    labels=[
        class_to_index[name]
        for name in test_classes
    ],
    target_names=test_classes,
    zero_division=0
)

print(report)

with open(
    RESULTS_DIR / "test_classification_report.txt",
    "w",
    encoding="utf-8"
) as f:
    f.write(report)

# =====================================
# 7. CONFUSION MATRIX
# =====================================

labels = [
    class_to_index[name]
    for name in test_classes
]

cm = confusion_matrix(
    y_true,
    y_pred,
    labels=labels
)

fig, ax = plt.subplots(figsize=(18, 16))

display = ConfusionMatrixDisplay(
    confusion_matrix=cm,
    display_labels=test_classes
)

display.plot(
    ax=ax,
    xticks_rotation=90,
    cmap="Blues",
    colorbar=False
)

plt.title(
    "Sanskrit Akshara - Independent Test Confusion Matrix"
)

plt.tight_layout()

plt.savefig(
    RESULTS_DIR / "test_confusion_matrix.png",
    dpi=300,
    bbox_inches="tight"
)

plt.close()

# =====================================
# 8. SAVE SUMMARY
# =====================================

summary = {
    "test_accuracy": float(accuracy),
    "test_images": int(len(y_true)),
    "test_classes": len(test_classes),
    "model_classes": len(all_classes)
}

with open(
    RESULTS_DIR / "test_summary.json",
    "w"
) as f:
    json.dump(summary, f, indent=4)

print("\n========== EVALUATION COMPLETED ==========")

print("Test accuracy:", round(accuracy * 100, 2), "%")
print("Test images:", len(y_true))
print("Test classes:", len(test_classes))

print("\nSaved files:")
print("test_classification_report.txt")
print("test_confusion_matrix.png")
print("test_summary.json")

print("\n==========================================")
