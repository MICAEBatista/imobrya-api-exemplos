# IMOBRYA IA — exemplos de integração da API

Exemplos prontos para integrar as APIs da **IMOBRYA IA** ao seu CRM, ERP ou sistema imobiliário, em **cURL**, **JavaScript (Node.js 18+)** e **Python 3**.

- Site: https://imobryaia.com.br
- Teste sem programar: https://imobryaia.com.br/testar
- Status da API: https://imobryaia.com.br/status
- Criar conta gratuita e gerar a chave: https://imobryaia.com.br/painel

## Antes de começar

1. Crie a conta e gere uma **chave de API** no painel.
2. Guarde a chave numa variável de ambiente (nunca no código, no navegador ou no aplicativo):

```bash
export IMOBRYA_API_KEY="SUA_CHAVE"
```

3. Todas as chamadas usam a base `https://imobryaia.com.br/v1` e o cabeçalho `Authorization: Bearer SUA_CHAVE`.

> A chave dá acesso ao saldo da sua conta. Use-a só no seu servidor. Se ela vazar, revogue no painel e crie outra.

## APIs e exemplos

| API | Endpoint | cURL | JavaScript | Python |
|---|---|---|---|---|
| Análise de contrato | `POST /contratos/analisar` | [curl](curl/analisar.sh) | [js](javascript/analisar.mjs) | [py](python/analisar.py) |
| Comparador de versões | `POST /contratos/comparar` | [curl](curl/comparar.sh) | [js](javascript/comparar.mjs) | [py](python/comparar.py) |
| Monitor de carteira (vencimentos e reajustes) | `POST /contratos/monitor-carteira` | [curl](curl/monitor-carteira.sh) | [js](javascript/monitor-carteira.mjs) | [py](python/monitor_carteira.py) |
| Anúncio de imóvel | `POST /imoveis/anuncio` | [curl](curl/anuncio.sh) | [js](javascript/anuncio.mjs) | [py](python/anuncio.py) |
| Inteligência de carteira (guardar leads, match, reativação e fila do dia) | `POST /carteira/...` | [curl](curl/carteira.sh) | [js](javascript/carteira.mjs) | [py](python/carteira.py) |
| Saldo e controle de gastos | `GET /saldo` | [curl](curl/saldo.sh) | — | — |

Preços atualizados: https://imobryaia.com.br/#precos

## Boas práticas

- **Tempo limite (timeout):** a análise de contrato leva de 1 a 3 minutos. Use um timeout de pelo menos 6 minutos. As demais APIs respondem em segundos. Veja os tempos em https://imobryaia.com.br/status
- **Erros:**
  - `402`: saldo insuficiente; nada é cobrado.
  - `429`: limite de chamadas ou de gasto atingido.
  - `403`: conta bloqueada ou cadastro da empresa incompleto (`cadastro_incompleto`): complete os dados no painel. Nada é cobrado.
  - `400` ou `413`: dados inválidos ou grandes demais; nada é cobrado.
  - `503`: erro do nosso sistema; o valor volta integralmente ao saldo.
  - **Confira sempre o campo `"erro"` no corpo, mesmo com status `200`.** Chamadas longas (análise de contrato, anúncio) começam a responder após 15 s para a conexão não cair; se a IA falhar depois disso, o status já saiu como `200` e a resposta vem como `{"erro": {"codigo": "erro_do_sistema", ...}}`, com o valor devolvido ao saldo. Os clientes de exemplo (`python/imobrya.py`, `javascript/imobrya.mjs`) já fazem essa conferência.
- **Sem cobrança duplicada:** envie o cabeçalho `Idempotency-Key` (ex.: o ID do pedido no seu sistema). Reenviar a mesma chamada em até 24 h devolve a mesma resposta, sem nova cobrança (cabeçalho `Idempotency-Replayed: true`). Se a primeira ainda estiver processando, o reenvio recebe `409`.
- **Limites:** por chave, por minuto, 60 chamadas de análise, comparador e anúncio e 300 das demais; até 10 chamadas em processamento ao mesmo tempo por conta. Ao receber `429`, espere os segundos indicados no cabeçalho `Retry-After` e tente de novo.
- **Saldo baixo:** as respostas trazem `"saldo_baixo": true` quando o saldo fica abaixo do aviso configurado no painel.
- **Fotos no anúncio (opcional):** envie até 15 em `"fotos": [{"url": "https://..."}, {"base64": "..."}]`; a resposta traz as fotos na ordem sugerida, com ambiente, legenda, qualidade e capa.
- **Avaliação (opcional, grátis):** envie `POST /feedback` com `{"id": "ID_DA_RESPOSTA", "nota": 1 a 5}` para ajudar a melhorar a qualidade.
- **Privacidade (LGPD):** envie só o necessário. Na carteira de leads, não envie telefone, e-mail ou documentos dos leads. Uma cópia anonimizada pode ser usada para melhorar a IA; a coleta pode ser desligada no painel.
- **Resultados:** a análise é um apoio à revisão e não substitui o parecer de um advogado.

## Suporte

Dúvidas técnicas ou de integração: imobryaimobryaia@gmail.com

## Licença

Os exemplos deste repositório são livres para uso (licença MIT). O uso da API segue os [Termos de Uso](https://imobryaia.com.br/termos).
