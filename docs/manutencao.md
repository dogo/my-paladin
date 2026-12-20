# Monitoramento dos guias

O monitor consulta as oito fontes principais listadas em `guides.json` e compara seu conteúdo com os snapshots aceitos. A data da última revisão e o patch de referência aparecem no painel do addon.

A consulta não altera as regras, os perfis nem a data de revisão. Mudanças precisam ser revisadas e aceitas manualmente.

## Consultar mudanças

Na raiz do repositório:

```sh
python scripts/check_guides.py
```

Leia `.guide-monitor/report.md`. O estado fica em `.guide-monitor/state.json` e os relatórios anteriores em `.guide-monitor/history/`. Esses arquivos locais não entram no Git.

| Saída | Resultado |
| --- | --- |
| `0` | Sem mudanças |
| `2` | Revisão pendente |
| `1` | Erro na consulta |

A primeira captura exige revisão. Mudanças continuam pendentes nas consultas seguintes até serem aceitas. Falhas de acesso ou páginas não reconhecidas preservam os snapshots anteriores.

O monitor extrai o corpo dos artigos e suas subseções, ignorando navegação, comentários e anúncios. Registra links adicionais de guias encontrados no corpo, mas não percorre todo o banco de itens e missões. Conteúdo disponível apenas em widgets JavaScript pode não ser extraído.

## Aceitar uma revisão

Leia as fontes alteradas, ajuste as regras necessárias e execute os testes antes de aceitar:

```sh
python scripts/check_guides.py --accept
```

Para uma revisão correspondente a outro patch:

```sh
python scripts/check_guides.py --accept --patch 1.60.2
```

Substitua o patch pelo valor correto. A aceitação atualiza `guides.json` e `MyPaladin/GuideInfo.lua`; não modifica as regras do addon. Reinstale os arquivos atualizados para levar a nova referência ao jogo.

### Antes de aceitar: registrar o que mudou

A aceitação substitui os snapshots revisados pelos atuais, e o relatório guarda só um trecho de cada diff. Depois do `--accept`, a versão anterior das páginas não existe mais. O que não for registrado antes se perde, como aconteceu com a mudança de Rotation de 14/12/2026.

Com a revisão ainda pendente, gere o diff completo das páginas alteradas:

```sh
python -I -c "import json,difflib;s=json.load(open('.guide-monitor/state.json'));[print(f'== {k}',*difflib.unified_diff(s['reviewed'][k]['text'].splitlines(),v['text'].splitlines(),lineterm='',n=1),sep='\n') for k,v in s['latest'].items() if v['text']!=s['reviewed'].get(k,{}).get('text')]"
```

Use esse diff para conferir e atualizar, antes de aceitar:

1. **Regras do addon e testes**, quando a mudança afetar rotação, selos, ecos, preparação ou habilidades.
2. **`docs/guia-wowhead.md`**: uma entrada por página alterada, com a data da consulta, o que mudou e o impacto no addon ("sem impacto" também conta).
3. **`docs/cobertura-guia.md`**: payloads de talentos e gear planner, IDs de itens e contagens que tenham mudado. Copie os valores do diff; não os deixe para depois.
4. **`MyPaladin/Training.lua`**: se a revisão mudar a ordem de talentos ou as magias obrigatórias do guia de leveling, atualize as tabelas.
5. **`docs/roadmap.md`** e versão: uma linha na tabela e a versão nova em `MyPaladin/MyPaladin.toc` e no `addon=` de `MyPaladin/Diagnostics.lua`.

Depois disso, aceite, rode os testes, faça o commit e reinstale com `python scripts/install_addon.py`. Para conferir, a versão e a data da revisão na pasta instalada devem ser as mesmas do repositório.

## Agendamento com systemd

As unidades em `ops/` consultam os guias diariamente às **09:00 de America/Sao_Paulo**. Ajuste `WorkingDirectory` e `ExecStart` no arquivo `.service` para o caminho do seu clone antes de instalar.

```sh
mkdir -p ~/.config/systemd/user
cp ops/mypaladin-guide-check.service ops/mypaladin-guide-check.timer ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now mypaladin-guide-check.timer
```

Para executar uma consulta e conferir o resultado:

```sh
systemctl --user start mypaladin-guide-check.service
systemctl --user list-timers mypaladin-guide-check.timer
journalctl --user -u mypaladin-guide-check.service -n 30
```

O timer recupera execuções perdidas quando o gerenciador do usuário voltar a funcionar. O serviço trata saída `2` como revisão pendente e tenta mostrar uma notificação com `notify-send`, quando disponível. O resultado permanece no relatório e no journal se a notificação falhar.

O agendamento consulta e notifica; não aceita revisões nem instala atualizações. Não use `--accept` no timer.

### Migrar o timer com o nome antigo

Se `mypalladin-guide-check.timer` já estiver instalado, desative-o antes de habilitar o nome corrigido para evitar duas consultas:

```sh
systemctl --user disable --now mypalladin-guide-check.timer
cp ops/mypaladin-guide-check.service ops/mypaladin-guide-check.timer ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now mypaladin-guide-check.timer
```

Os arquivos antigos podem ser arquivados fora de `~/.config/systemd/user/` após conferir `systemctl --user list-timers mypaladin-guide-check.timer`. O caminho do clone em `WorkingDirectory`/`ExecStart` precisa continuar correspondendo à pasta real, mesmo que o clone local ainda tenha o nome antigo.
