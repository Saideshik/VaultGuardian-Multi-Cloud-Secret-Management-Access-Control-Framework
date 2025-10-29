from typing import Optional
import os
import hvac

class KVClient:
    def __init__(self, url: Optional[str] = None, token: Optional[str] = None, kv_mount: str = "kv"):
        self.url = url or os.getenv("VAULT_ADDR", "http://127.0.0.1:8200")
        self.token = token or os.getenv("VAULT_TOKEN", "root")
        self.kv_mount = kv_mount
        self.client = hvac.Client(url=self.url, token=self.token)

    def get(self, path: str, name: str) -> Optional[str]:
        resp = self.client.secrets.kv.v2.read_secret_version(path=path, mount_point=self.kv_mount)
        data = resp["data"]["data"]
        return data.get(name)

    def put(self, path: str, kv: dict):
        self.client.secrets.kv.v2.create_or_update_secret(path=path, secret=kv, mount_point=self.kv_mount)
