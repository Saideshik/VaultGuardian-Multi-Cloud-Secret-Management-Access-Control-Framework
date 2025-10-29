import argparse, os, secrets, string
from .kv_client import KVClient

def gen_password(length=24):
    alphabet = string.ascii_letters + string.digits + "!@#$%^&*()-_=+."
    return "".join(secrets.choice(alphabet) for _ in range(length))

def rotate_secret(name: str, path: str, provider: str):
    kv = KVClient()
    new_value = gen_password()
    kv.put(path, {name: new_value})
    print(f"[+] Rotated secret {name} at {path} (provider hint: {provider})")

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--name", required=True, help="Secret name (e.g., APP_DB_PASSWORD)")
    ap.add_argument("--kv-path", default="kv/app", help="Vault KV path (without mount)")
    ap.add_argument("--provider", choices=["aws","azure","gcp"], required=True)
    ap.add_argument("--rotate", action="store_true", help="Perform rotation")
    args = ap.parse_args()

    if args.rotate:
        rotate_secret(args.name, args.kv_path.replace("kv/", "", 1), args.provider)
    else:
        print("Nothing to do; add --rotate")

if __name__ == "__main__":
    main()
