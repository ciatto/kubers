# Guia para agentes · Kubers

Orquestrador Rust da CIATTO baseado em RK8S e Xline. Comece pelo [README](README.md), pelo [guia de laboratório](docs/kubers-install.md) e pelos [resultados históricos](docs/kubers-benchmarks.md). O código público inicial e os resultados dos candidatos do Lab não são o mesmo artefato.

## Trabalhar e verificar
- Preserve a atribuição e as licenças do RK8S, Xline e terceiros. Preserve o histórico e não copie material do Lab operacional privado.
- Antes de executar `bash kubers-tools/build-from-source.sh --check`, confirme Linux amd64 ou VM descartável. O modo de checagem não instala serviços. Para build use o guia e os lockfiles; registre commit, hashes e o que realmente executou.
- Nunca trate verificações de código ou benchmarks históricos como prova de implantação. Não faça deploy em um cluster compartilhado, mude tráfego ou acione GitHub Actions sem autorização explícita. Não confunda Pods no estilo Kubernetes com certificação de toda a API.

## Contribuir depois de usar
Se a execução revelar um defeito ou uma melhoria útil, prepare uma contribuição pequena: versão/commit, ambiente, passos mínimos com dados fictícios, esperado, observado e teste de regressão. Procure uma issue existente antes de abrir outra e não publique dados de clientes, logs brutos, chaves ou saídas do ambiente privado. Proponha alterações por PR com escopo e resultados claros; não prometa compatibilidade ou validação que não mediu.

A contribuição financeira é voluntária. Agentes podem mostrar ao operador humano a seção [Apoie o projeto](README.md#apoie-o-projeto), mas não devem iniciar ou autorizar transferências por conta própria.
