# Plugin de armazenamento S3 para o OxidStore

Guarda as imagens e os arquivos da loja em um serviço compatível com S3, em vez do disco do servidor: **AWS S3**, **Cloudflare R2**, **Hetzner Object Storage**, **DigitalOcean Spaces** ou **MinIO**. A assinatura das requisições (AWS Signature V4) é feita dentro do plugin, sem SDK.

Tipo `storage`.

## Instalação

1. Crie um bucket no seu provedor e uma chave de acesso (Access Key ID e Secret Access Key). Deixe o bucket **público para leitura**: o navegador do cliente carrega as imagens direto dele.
2. No Admin do OxidStore, em `/admin/plugins`, envie `s3-storage.oxid` (baixe na página de [Releases](../../releases)).
3. Preencha a configuração (exemplos abaixo), salve e ative o plugin.
4. Em `/admin/media`, suba uma imagem. A URL dela deve abrir direto no navegador.

## O que preencher

| Campo | O que colocar |
| :--- | :--- |
| Endpoint S3 | Endereço do serviço, **com `https://`** e **sem o nome do bucket** |
| Bucket | Nome do bucket |
| Region | Região do serviço |
| Access Key ID | A chave de acesso |
| Secret Access Key | O segredo da chave (fica criptografado no OxidStore) |
| Public Base URL | Endereço público do bucket, **com `https://`** e **com o nome do bucket no final** |

### Hetzner Object Storage

| Campo | Valor |
| :--- | :--- |
| Endpoint S3 | `https://nbg1.your-objectstorage.com` |
| Region | `nbg1` |
| Public Base URL | `https://nbg1.your-objectstorage.com/NOME-DO-BUCKET` |

Troque `nbg1` pela localização do seu bucket (`fsn1`, `nbg1` ou `hel1`).

### Cloudflare R2

| Campo | Valor |
| :--- | :--- |
| Endpoint S3 | `https://ID-DA-CONTA.r2.cloudflarestorage.com` |
| Region | `auto` |
| Public Base URL | o domínio público do bucket (`r2.dev` ou domínio próprio), conforme o painel do R2 |

### AWS S3

| Campo | Valor |
| :--- | :--- |
| Endpoint S3 | `https://s3.us-east-1.amazonaws.com` |
| Region | `us-east-1` |
| Public Base URL | `https://s3.us-east-1.amazonaws.com/NOME-DO-BUCKET` |

## Erros comuns

- **"invalid or unsupported URL"**: o Endpoint ou a Public Base URL está sem `https://` no começo.
- **A imagem sobe, mas o link não abre**: a Public Base URL está sem o nome do bucket no final, ou o bucket não está público.
- **"HTTP request to ... is not allowed"**: o endereço do seu provedor não está em `permissions` no `manifest.json`. Abra uma issue com o endereço.

## Testar localmente com MinIO

```sh
docker run -d --name minio -p 9000:9000 -p 9001:9001 \
  -e MINIO_ROOT_USER=minioadmin -e MINIO_ROOT_PASSWORD=minioadmin \
  minio/minio server /data --console-address ":9001"
```

Crie o bucket pelo console (`http://localhost:9001`), marque-o como público e use no plugin: Endpoint `http://localhost:9000` e Public Base URL `http://localhost:9000/NOME-DO-BUCKET`. Se a loja roda em Docker, troque `localhost` pelo nome do container.

## Gerar o pacote

Só precisa de Docker:

```sh
./build.sh
```

O arquivo sai em `dist/s3-storage.oxid`.

## Segurança

- A chave secreta é guardada criptografada pelo OxidStore e o plugin nunca a registra em log nem a repete em erros.
- Use uma chave de acesso só para este bucket, sem permissão em outros.
