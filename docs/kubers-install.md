# Build e instalação em laboratório

**Para quem quer testar:** esta é uma receita inicial a partir do código-fonte, ainda sem binários oficiais do Kubers nem recibo de instalação deste checkout. Use Linux amd64 numa VM descartável. Não aplique manifests de exemplo no cluster que já opera seus serviços.

## 1. Obter o código

```sh
git clone https://github.com/ciatto/kubers.git
cd kubers
git rev-parse HEAD
```

## 2. Compilar os componentes

Instale Rust/Cargo e os pré-requisitos nativos das duas árvores: toolchain C/C++, CMake, pkg-config, Clang/libclang e Protobuf conforme exigido por sua distribuição e pelas dependências. Uma primeira compilação precisa acessar as dependências pinadas ou usar um cache previamente preparado. Consulte os guias de origem antes de escolher versões.

```sh
bash kubers-tools/build-from-source.sh --check
bash kubers-tools/build-from-source.sh
```

O script cria um diretório novo ao lado do checkout por padrão e compila RKS/RKL e Xline separadamente com os lockfiles. Não instala serviços, não abre portas e não modifica Kubernetes, Docker ou sua VM. Se a compilação falhar, preserve a saída do Cargo e o commit para diagnóstico; um build bem-sucedido não comprova o funcionamento de um cluster.

## 3. Testar um cluster separado

Siga o guia [RKS–RKL com Xline](../project/rks/README.md) para inicializar o Xline dentro da VM descartável e apontar RKS e RKL para ele. Use as configurações de autenticação e certificados do guia. Comece com um Pod de teste e confira uma requisição HTTP; remova o Pod e reinicie o ambiente de teste para verificar a recuperação. Os exemplos upstream podem usar ferramentas adicionais na preparação; não há instalador Kubers de um comando publicado nesta etapa.

A prontidão para produção exige um artefato otimizado identificável, instruções de instalação verificadas em ambiente limpo e um caminho de retorno exercitado. Não trate compatibilidade com alguns manifests como compatibilidade com todo Kubernetes.
