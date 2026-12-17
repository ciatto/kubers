# O que o Lab da CIATTO comprovou

Os ensaios abaixo são de candidatos de laboratório **distintos**, usando workloads sintéticos. São marcos do desenvolvimento do RK8S/Xline na CIATTO, **não benchmarks desta revisão do Kubers**, não constituem SLA e não comprovam superioridade frente a outro orquestrador.

| Candidato | Cenário | Resultado observado | Limite |
| --- | --- | --- | --- |
| V39 | VM de 3 vCPU e 4 GiB; um membro Xline | 200 Pods; 44.628 respostas HTTP bem-sucedidas no ciclo; p95 de 55,923 ms | Em outra rodada o teste falhou ao tentar chegar a 100 Pods. |
| V52 | Teste de ciclo de vida da rede e escala em laboratório | 200 Pods; 44.158 respostas HTTP sem erros no replay; descritores do RKL voltaram ao valor inicial após remover as cargas | Não é prova de HA entre servidores. |
| V60 | Dois ciclos com 200 Pods e três membros Xline no mesmo host | 2/2 passaram; 45.074 respostas HTTP sem erros no total; recuperação de quorum em 2,737 s e 2,808 s | Três membros no mesmo host não são três domínios de falha. |
| V78 | Dois ensaios em VMs com boot independente e recuperação integrada de quorum | 2/2 passaram; 44.372 respostas HTTP sem erro e 404 remoções de Pod nos dois ensaios | Boot independente não prova HA de três servidores físicos. |
| V105 | Correção candidata do log persistente do Xline | 106/106 testes CURP; 2/2 recuperações a frio; 303 registros preservados e uma nova escrita persistente em cada execução | Binário de depuração, em um host de laboratório; não valida uma release otimizada. |

Também houve falhas de escalabilidade e recuperação em outros candidatos. A primeira release instalável do Kubers deve trazer **um único commit**, binários com checksums e recibo de teste de instalação limpa, Pod HTTP, reinício e recuperação. Até lá, não transferir os resultados de um candidato para outro. Não foram publicados dumps, configuração de infraestrutura, arquivos de VM nem logs privados aqui.
