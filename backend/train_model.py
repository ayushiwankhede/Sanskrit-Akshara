
import os
import json
import numpy as np
import tensorflow as tf
import matplotlib.pyplot as plt

from pathlib import Path
from sklearn.metrics import (
    classification_report,
    confusion_matrix,
    ConfusionMatrixDisplay
)

# ==========================================
# 1. CONFIGURATION
# ==========================================

DATASET_DIR = Path(
    r"C:\Users\Acer\Downloads\archive (3)\DevanagariHandwrittenCharacterDataset"
)

TRAIN_DIR = DATASET_DIR / "Train"

BASE_DIR = Path(__file__).resolve().parent
MODEL_DIR = BASE_DIR / "models"
RESULTS_DIR = BASE_DIR / "results"

MODEL_DIR.mkdir(exist_ok=True)
RESULTS_DIR.mkdir(exist_ok=True)

IMG_SIZE = (64, 64)
BATCH_SIZE = 64
EPOCHS = 20
SEED = 42

MODEL_PATH = MODEL_DIR / "sanskrit_cnn.keras"

# ==========================================
# 2. VERIFY DATASET
# ==========================================

print("\n========== SANSKRIT AKSHARA CNN ==========")

if not TRAIN_DIR.exists():
    raise FileNotFoundError(f"Training folder not found: {TRAIN_DIR}")

print("Dataset found:", TRAIN_DIR)

# ==========================================
# 3. LOAD DATASET
# ==========================================

print("\nLoading images...")

train_ds = tf.keras.utils.image_dataset_from_directory(
    TRAIN_DIR,
    labels="inferred",
    label_mode="int",
    color_mode="grayscale",
    image_size=IMG_SIZE,
    batch_size=BATCH_SIZE,
    validation_split=0.20,
    subset="training",
    seed=SEED,
    shuffle=True
)

val_ds = tf.keras.utils.image_dataset_from_directory(
    TRAIN_DIR,
    labels="inferred",
    label_mode="int",
    color_mode="grayscale",
    image_size=IMG_SIZE,
    batch_size=BATCH_SIZE,
    validation_split=0.20,
    subset="validation",
    seed=SEED,
    shuffle=True
)

class_names = train_ds.class_names
NUM_CLASSES = len(class_names)

print("\nNumber of classes:", NUM_CLASSES)
print("Class names:", class_names)

if NUM_CLASSES != 46:
    raise ValueError(
        f"Expected 46 classes, found {NUM_CLASSES}"
    )

# Save class mapping
with open(BASE_DIR / "class_names.json", "w", encoding="utf-8") as f:
    json.dump(class_names, f, ensure_ascii=False, indent=4)

# Optimize input pipeline
AUTOTUNE = tf.data.AUTOTUNE

train_ds = train_ds.prefetch(AUTOTUNE)
val_ds = val_ds.prefetch(AUTOTUNE)

# ==========================================
# 4. DATA AUGMENTATION
# ==========================================

augmentation = tf.keras.Sequential([
    tf.keras.layers.RandomRotation(0.04),
    tf.keras.layers.RandomTranslation(0.05, 0.05),
    tf.keras.layers.RandomZoom(0.08),
])

# ==========================================
# 5. BUILD CNN MODEL
# ==========================================

print("\nBuilding CNN model...")

model = tf.keras.Sequential([
    tf.keras.Input(shape=(64, 64, 1)),

    tf.keras.layers.Rescaling(1.0 / 255),

    augmentation,

    tf.keras.layers.Conv2D(
        32, (3, 3), activation="relu", padding="same"
    ),
    tf.keras.layers.BatchNormalization(),
    tf.keras.layers.MaxPooling2D((2, 2)),

    tf.keras.layers.Conv2D(
        64, (3, 3), activation="relu", padding="same"
    ),
    tf.keras.layers.BatchNormalization(),
    tf.keras.layers.MaxPooling2D((2, 2)),

    tf.keras.layers.Conv2D(
        128, (3, 3), activation="relu", padding="same"
    ),
    tf.keras.layers.BatchNormalization(),
    tf.keras.layers.MaxPooling2D((2, 2)),

    tf.keras.layers.Flatten(),

    tf.keras.layers.Dense(256, activation="relu"),
    tf.keras.layers.Dropout(0.4),

    tf.keras.layers.Dense(
        NUM_CLASSES,
        activation="softmax"
    )
])

model.compile(
    optimizer=tf.keras.optimizers.Adam(
        learning_rate=0.001
    ),
    loss="sparse_categorical_crossentropy",
    metrics=["accuracy"]
)

model.summary()

# ==========================================
# 6. TRAINING CALLBACKS
# ==========================================

callbacks = [
    tf.keras.callbacks.ModelCheckpoint(
        filepath=str(MODEL_PATH),
        monitor="val_accuracy",
        save_best_only=True,
        verbose=1
    ),

    tf.keras.callbacks.EarlyStopping(
        monitor="val_loss",
        patience=5,
        restore_best_weights=True,
        verbose=1
    ),

    tf.keras.callbacks.ReduceLROnPlateau(
        monitor="val_loss",
        factor=0.5,
        patience=2,
        min_lr=0.00001,
        verbose=1
    )
]

# ==========================================
# 7. TRAIN MODEL
# ==========================================

print("\nStarting CNN training...\n")

history = model.fit(
    train_ds,
    validation_data=val_ds,
    epochs=EPOCHS,
    callbacks=callbacks
)

# Load best saved model
model = tf.keras.models.load_model(MODEL_PATH)

# ==========================================
# 8. EVALUATE VALIDATION DATA
# ==========================================

print("\nEvaluating validation data...")

val_loss, val_accuracy = model.evaluate(val_ds)

print("\nValidation Accuracy:", round(val_accuracy * 100, 2), "%")
print("Validation Loss:", round(val_loss, 4))

# ==========================================
# 9. GENERATE PREDICTIONS
# ==========================================

y_true = np.concatenate([
    labels.numpy() for _, labels in val_ds
])

predictions = model.predict(val_ds, verbose=1)

y_pred = np.argmax(predictions, axis=1)

# Classification report
report = classification_report(
    y_true,
    y_pred,
    labels=list(range(NUM_CLASSES)),
    target_names=class_names,
    zero_division=0
)

print("\nCLASSIFICATION REPORT\n")
print(report)

with open(
    RESULTS_DIR / "classification_report.txt",
    "w",
    encoding="utf-8"
) as f:
    f.write(report)

# ==========================================
# 10. ACCURACY GRAPH
# ==========================================

plt.figure(figsize=(9, 5))

plt.plot(
    history.history["accuracy"],
    label="Training Accuracy"
)

plt.plot(
    history.history["val_accuracy"],
    label="Validation Accuracy"
)

plt.title("Sanskrit Akshara - Model Accuracy")
plt.xlabel("Epoch")
plt.ylabel("Accuracy")
plt.legend()
plt.grid(True)

plt.savefig(
    RESULTS_DIR / "accuracy.png",
    dpi=300,
    bbox_inches="tight"
)

plt.close()

# ==========================================
# 11. LOSS GRAPH
# ==========================================

plt.figure(figsize=(9, 5))

plt.plot(
    history.history["loss"],
    label="Training Loss"
)

plt.plot(
    history.history["val_loss"],
    label="Validation Loss"
)

plt.title("Sanskrit Akshara - Model Loss")
plt.xlabel("Epoch")
plt.ylabel("Loss")
plt.legend()
plt.grid(True)

plt.savefig(
    RESULTS_DIR / "loss.png",
    dpi=300,
    bbox_inches="tight"
)

plt.close()

# ==========================================
# 12. CONFUSION MATRIX
# ==========================================

cm = confusion_matrix(
    y_true,
    y_pred,
    labels=list(range(NUM_CLASSES))
)

fig, ax = plt.subplots(figsize=(20, 18))

display = ConfusionMatrixDisplay(
    confusion_matrix=cm,
    display_labels=class_names
)

display.plot(
    ax=ax,
    xticks_rotation=90,
    cmap="Blues",
    colorbar=False
)

plt.title("Sanskrit Akshara - Confusion Matrix")
plt.tight_layout()

plt.savefig(
    RESULTS_DIR / "confusion_matrix.png",
    dpi=300,
    bbox_inches="tight"
)

plt.close()

# ==========================================
# 13. FINAL RESULTS
# ==========================================

print("\n========== TRAINING COMPLETED ==========")

print("Best model:", MODEL_PATH)
print("Class mapping:", BASE_DIR / "class_names.json")

print("\nResults saved in:", RESULTS_DIR)

print("Validation Accuracy:", round(val_accuracy * 100, 2), "%")

print("\nGenerated files:")
print("- accuracy.png")
print("- loss.png")
print("- confusion_matrix.png")
print("- classification_report.txt")
print("- sanskrit_cnn.keras")

print("\n========================================")
