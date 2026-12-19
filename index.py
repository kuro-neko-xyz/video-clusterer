import argparse
import csv
import json
import shutil
import sys
from pathlib import Path

import cv2
import numpy as np
from sklearn.cluster import DBSCAN, AgglomerativeClustering

IMG_EXT = {".jpg", ".jpeg", ".png", ".webp", ".bmp"}
CACHE_VERSION = 1

# ---------------------------------------------------------------- helpers

def imread(path: Path):
  """cv2.imread that also works with non-ASCII paths (Windows)."""
  data = np.fromfile(str(path), dtype=np.uint8)
  return cv2.imdecode(data, cv2.IMREAD_COLOR) if data.size else None

# For vectors, it computes the 2-norm and protects against v being the 0 vector

def normalize(v: np.ndarray) -> np.ndarray:
  return v / np.clip(np.linalg.norm(v, axis=-1, keepdims=True), 1e-12, None)