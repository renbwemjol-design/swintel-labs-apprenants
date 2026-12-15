import os, json, time, urllib.request
import numpy as np

RAW_URL = os.environ.get("SUPABASE_URL", "VOTRE_SUPABASE_URL").rstrip("/")
SUPABASE_URL = RAW_URL[:-8] if RAW_URL.endswith("/rest/v1") else RAW_URL
SUPABASE_KEY = os.environ.get("SUPABASE_ANON_KEY", "VOTRE_SUPABASE_ANON_KEY")

def softmax_stable(Z: np.ndarray) -> np.ndarray:
    Z_shift = Z - np.max(Z, axis=1, keepdims=True)
    exp_Z = np.exp(Z_shift)
    return exp_Z / np.sum(exp_Z, axis=1, keepdims=True)

def forward_pass(X: np.ndarray, params: dict):
    # TODO 1a : Z1 = X @ W1 + b1, H = np.maximum(0, Z1), Z2 = H @ W2 + b2, Y_hat = softmax_stable(Z2)
    raise NotImplementedError("TODO 1a non implémenté")

def cross_entropy_loss(Y_hat: np.ndarray, Y_onehot: np.ndarray) -> float:
    # TODO 1b : -np.mean(np.sum(Y_onehot * np.log(Y_hat + 1e-12), axis=1))
    raise NotImplementedError("TODO 1b non implémenté")

def backward_pass(X: np.ndarray, Y_onehot: np.ndarray, params: dict, cache: dict) -> dict:
    # TODO 2 : Calculer dW1, db1, dW2, db2 via la Chain Rule
    raise NotImplementedError("TODO 2 non implémenté")

def executer_entrainement_et_audit():
    # TODO 3 : Charger DatasetUrgencesYabassi, vérifier gradients (< 1e-6), entraîner 400 époques
    # et enregistrer les métriques dans public."AuditPerceptronSwintel"
    print("Perceptron NumPy non implémenté.")

if __name__ == "__main__":
    executer_entrainement_et_audit()
