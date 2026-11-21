# Projeto Cloud – DermaPura Cosméticos (Case 3)

One-page da **DermaPura Cosméticos** publicada na **AWS EC2**, empacotada com **Docker** e com pipeline de **CI/CD no GitHub Actions**.

**Dupla:** Mateus de Alcantara Silva · Natália Bastazini Durães dos Santos
**Curso:** Análise e Desenvolvimento de Sistemas – Centro Universitário SENAI-SP

🌐 **Site no ar:** http://13.223.151.207 (EC2 `dermapura-web` com IP elástico)

## Arquitetura

```
git push (main) ──► GitHub Actions
                     ├─ CI: build da imagem Docker + teste da página (curl)
                     └─ CD: SSH na EC2 ──► git pull ──► docker build ──► docker run (porta 80)
                                                                   │
Usuário ──► http://IP-elástico-da-EC2 ──► container Nginx (one-page) ◄┘
```

## Estrutura

| Arquivo | Função |
|---|---|
| `index.html` | One-page da DermaPura (rodapé mostra a instância que serviu a página) |
| `Dockerfile` | Imagem Nginx Alpine com a página e healthcheck |
| `docker/40-instance-label.sh` | Grava o rótulo da instância no rodapé ao iniciar o container |
| `.github/workflows/ci-cd.yml` | Pipeline CI/CD |

## Secrets usados pelo pipeline

| Secret | Conteúdo |
|---|---|
| `EC2_HOST` | IP elástico da instância |
| `EC2_USER` | `ec2-user` |
| `EC2_SSH_KEY` | chave privada (labsuser.pem) |

## Rodar localmente

```bash
docker build -t dermapura .
docker run -d -p 8080:80 -e INSTANCE_LABEL=local dermapura
```
