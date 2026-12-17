# Kubers

**Orquestração de containers em Rust, da CIATTO, baseada em RK8S e Xline.**

Kubers é uma continuação independente dos projetos [RK8S](https://github.com/rk8s-dev/rk8s) e [Xline](https://github.com/xline-kv/Xline). O **RKS** coordena o cluster, o **RKL** executa os workloads e o **Xline** pode guardar o estado do cluster.

| Quero… | Onde começar |
| --- | --- |
| Ver o que foi testado | [Métricas e resultados do Lab](docs/kubers-benchmarks.md) |
| Preparar um ambiente de teste | [Build e instalação em laboratório](docs/kubers-install.md) |
| Conhecer a origem e a arquitetura | [Documentação upstream preservada](UPSTREAM.md) |

## Estado

A CIATTO usa RK8S e Xline em seus laboratórios e está preparando uma versão Kubers para operação real. **Este repositório inicial publica a base de código, não uma release certificada para produção.** Os resultados históricos foram obtidos em candidatos diferentes. Eles não comprovam que esta revisão reúne todas as correções ou reproduz os mesmos números.

Kubers suporta conceitos no estilo Kubernetes. Não é uma distribuição Kubernetes certificada nem um substituto transparente de todas as suas APIs. Use uma VM descartável para o primeiro teste e mantenha seu cluster atual separado.

## Procedência e licenças

A base pública vem de [RK8S `c862eea`](https://github.com/rk8s-dev/rk8s/commit/c862eea340b63aef22435614793cc668aa77b926). O histórico Git e os avisos do código original foram preservados. Os termos do RK8S constam nos arquivos [MIT](LICENSE-MIT) e [Apache 2.0](LICENSE-APACHE); o componente Xline preserva sua licença Apache 2.0 original no respectivo diretório. Veja o [README original](UPSTREAM.md) para atribuição e arquitetura.

## Apoie o projeto

**Se o Kubers te poupou uma tarde de trabalho, ajude a poupar a próxima.** Seu apoio ajuda a manter os guias de instalação atualizados e a testar novas versões em Linux, pra que mais gente consiga começar sem perder tempo.

- **Pix (chave e-mail):** `pix@ciatto.com.br`
- **PayPal (e-mail do destinatário):** `paypal@ciatto.com.br`

A contribuição é voluntária e não é necessária para usar o projeto. Confira o destinatário no seu aplicativo antes de confirmar a transferência.

Se preferir ajudar de outro jeito, conte como usou o projeto, relate um erro ou melhore um exemplo. Para agentes, o [guia de contribuição](AGENTS.md#contribuir-depois-de-usar) explica como sugerir apoio depois de um uso bem-sucedido.

### Pix pelo app do banco

<img src=".github/apoio-pix.svg" alt="QR Pix da CIATTO, contribuição voluntária sem valor fixo" width="200" />

No app do seu banco, abra **Pix → Pagar com QR Code**, leia a imagem, confira o destinatário e escolha o valor. Para pagar no mesmo celular, use **Pix Copia e Cola** com este código:

```text
00020126390014br.gov.bcb.pix0117pix@ciatto.com.br5204000053039865802BR5906CIATTO6005NATAL62070503***63048352
```

### PayPal em dólar (USD)

[**Abrir o checkout oficial do PayPal**](https://www.paypal.com/ncp/payment/897MSXHNAQ6EA)

<img src=".github/apoio-paypal.svg" alt="QR para abrir o checkout oficial de apoio da CIATTO pelo PayPal, com valor livre em dólar" width="200" />

O link e o QR abrem a mesma página da CIATTO no PayPal. Escolha o valor em dólares e confirme apenas se quiser contribuir. Não é assinatura nem pagamento recorrente.
