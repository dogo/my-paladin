# Pesquisa para o My Paladin

Consulta em 14/11/2026. Referência solicitada: guia de Retribution PvE do Wowhead para **WoW: Forever**, identificado nas páginas como patch 1.60.1.

Ambiente informado pelo jogador: servidor **PvE**, jogo em **inglês**, versão **1.60.1 (70938)**. Foco confirmado: **leveling, dungeons e raids**, com um **perfil ativo** que muda o comportamento do addon. Nível e talentos ainda não foram informados; o painel lê o nível do jogador.

## Cobertura da leitura

Lido o texto disponível das oito páginas principais e dos dois complementos de beta encontrados na navegação/indexação. A leitura abrange as subseções, incluindo as variantes de rotação. Calculadoras interativas e alguns campos de itens não aparecem completos na extração: não considero suas distribuições de talentos ou estatísticas verificadas. Links individuais de cada item, missão ou habilidade não fazem parte desta cobertura; três habilidades centrais foram consultadas adicionalmente.

| Página | Atualização exibida | Leitura e implicação para o addon |
| --- | --- | --- |
| [Overview](https://www.wowhead.com/forever/guide/classes/paladin/retribution/overview-pve-dps) | 14/11/2026 | Mudanças de habilidades e talentos, viabilidade, iniciantes, sistemas, raças e profissões. O foco envolve dano físico e Sagrado, utilidade e sustentação de mana. Não transportar regras de outras versões do WoW. |
| [Talents & Builds](https://www.wowhead.com/forever/guide/classes/paladin/retribution/talent-builds-pve-dps) | 13/11/2026 | Builds de raid, dungeon e PvP, com caminhos Unsealed Wrath e Shockadin. Dungeon usa essencialmente a build de raid. As duas opções precisam de comportamentos diferentes; as árvores interativas não foram verificadas ponto a ponto. |
| [Rotation](https://www.wowhead.com/forever/guide/classes/paladin/retribution/rotation-cooldowns-pve-dps) | 19/11/2026 | Selos por arma/build, alvo único, área, Shockadin e cooldowns ofensivos/defensivos. Judgement não remove o selo. Unsealed Wrath acumula três ecos de Command em PvE (revisão de 27/11/2026; antes eram dois); troca para Righteousness, acerta e retorna a Command. Shockadin abre com Crusader e depois mantém Righteousness (revisão de 19/11/2026). Mana limita o uso de Consecration. |
| [Enchants & Consumables](https://www.wowhead.com/forever/guide/classes/paladin/retribution/enchants-consumables-pve-dps) | 31/10/2026 | Encantamentos por slot, poções, elixires, efeitos de arma e comida. Ainda focado em leveling. Há opções de spell power e força/AP; comparações de nível máximo seguem provisórias. Poções compartilham cooldown; comida e efeito temporário de arma têm restrições de acumulação. |
| [Stat Priority](https://www.wowhead.com/forever/guide/classes/paladin/retribution/stat-priority-pve-dps) | 31/10/2026 | Weapon Skill, arma, Hit, Expertise, Spell Damage, Intelecto, força/AP, agilidade/crítico e stamina. O guia apresenta 9% de Hit e 6,5% de Expertise como referências ainda dependentes de confirmação e Weapon Skill. Não converter essa ordem em pesos numéricos de equipamento. |
| [Leveling](https://www.wowhead.com/forever/guide/classes/paladin/retribution/dps-leveling-tips) | 14/11/2026 | Talentos, treinamento obrigatório/opcional, selos, rotações, profissões, camping, Legacy, consumíveis e dicas. Holy Strike chega cedo; o ciclo de ecos depende do talento Unsealed Wrath. Legacy pode antecipar talentos. O addon deve considerar habilidades e talentos realmente aprendidos, além do nível. |
| [Best-in-Slot Gear](https://www.wowhead.com/forever/guide/classes/paladin/retribution/bis-gear) | 14/11/2026 | Conjuntos e avaliação por slot, incluindo armas e librams. Diversos slots continuam sem ranking e os bônus de conjunto são explicitamente provisórios. Não há uma lista completa e definitiva para implementar como avaliador automático. |
| [Abilities](https://www.wowhead.com/forever/guide/classes/paladin/retribution/dps-abilities) | 13/11/2026 | Dano, selos, cura, auras, bênçãos, utilidade e controle. Exorcism depende de alvo Undead/Demon; Hammer of Wrath exige alvo abaixo de 20%. Judgement é descrito fora do GCD, relevante para a apresentação dos avisos. |
| [Level 20](https://www.wowhead.com/forever/guide/classes/paladin/retribution/level-20-dps-overview) | 29/09/2026 | Contexto de beta: builds, rotação, equipamentos de dungeon/missão/crafting, camping e missões de classe. Útil como histórico; preferências e talentos devem ser revalidados nas páginas atuais e no cliente. |
| [Level 30](https://www.wowhead.com/forever/guide/classes/paladin/retribution/level-30-dps-overview) | 10/10/2026 | Contexto de beta, explicitamente sem novas atualizações. Inclui talentos/Legacy, rotação, equipamentos, camping e missões. Ainda usa Twist of Light e números antigos de talentos; não serve como regra atual de combate. |

## Revisão de 27/11/2026

- **Rotation / Leveling**: em PvE, acumular **3** ecos de Command antes de trocar para Righteousness (antes eram 2, com 3 só para burst/PvP). O addon passou a pedir a troca com 3 ecos.
- **Abilities**: Judgement of Command passa a contar como ataque corpo a corpo. Não há regra do addon que dependa disso. Ainda não conferimos no cliente se ele consome os ecos.
- **Stat Priority**: nova lista baseada em simuladores, com caps (Hit corpo a corpo 8%, Hit de feitiço 17%, Expertise 6,5%/14%). O addon não avalia atributos.
- **Enchants & Consumables**: a página agora cobre o nível máximo. Os lembretes de preparação do addon são genéricos e não mudam.
- **Overview, Talents & Builds, BiS**: só mudanças de texto, PvP e apresentação de tier sets. Sem impacto no addon.

## Revisões de dezembro de 2026

Os relatórios do monitor guardam só um trecho de cada diff, e os snapshots anteriores não são mantidos após a aceitação. Abaixo está o que os trechos mostram; o restante de cada mudança não foi registrado.

- **08/12 — Enchants & Consumables**: a seção de encantamentos deixou de ser só para leveling e passou a ranquear opções de nível máximo. Os lembretes de preparação do addon são genéricos e não mudam.
- **14/12 — Talents & Builds**: saiu o aviso de que as builds mudaram entre a beta e o lançamento. Sem impacto no addon.
- **14/12 — Rotation**: mudança no parágrafo introdutório; o trecho guardado não mostra qual. As regras do addon não foram alteradas na 0.12.9.
- **14/12 — Enchants & Consumables**: opções separadas para Shockadin, AoE e versão econômica em alguns slots. Sem impacto nos lembretes.
- **14/12 — Leveling**: nova seção de equipamentos de leveling, com tabela de armas recomendadas. O addon não avalia equipamentos.
- **14/12 — BiS**: os bônus de tier datamined da beta deram lugar ao aviso de um rework de itens na terça seguinte.
- **20/12 — BiS**: o BiS foi atualizado após o rework de 15/12; Tier 1 com ilvl 70–72 e novos sets nos planners UW e Shockadin. Payloads em [cobertura](cobertura-guia.md). Sem impacto no addon.
- **22/12 — BiS**: rankings de raid publicados para Unsealed Wrath e Shockadin nos 14 grupos de equipamentos, com abas para as opções pré-raid anteriores. UW prioriza cinco peças do Tier 1 (ombros, peito, mãos, pernas e pés); Shockadin usa peças avulsas. Os principais trinkets continuam vindo de conteúdo pré-raid e armas/trinkets podem mudar de valor conforme o bioma e o tipo de inimigo. Os cinco planners continuam iguais. Novos IDs, rankings e ressalvas em [cobertura](cobertura-guia.md). Sem impacto nas regras do addon, que acompanha equipamento para diagnóstico e escolha de selo por tipo/velocidade da arma.

A coluna "Atualização exibida" da tabela acima é de 14/11/2026, exceto a data de Rotation; o monitor não registra a data exibida nas páginas.

## Conferências adicionais e divergências

- [Unsealed Wrath](https://www.wowhead.com/forever/spell=1310735/unsealed-wrath): o tooltip descreve cópias do selo por 15 segundos, até três acúmulos. Um ataque que acerta com outro selo consome as cópias, cada uma com a chance normal de ativar o selo armazenado. Trocar o selo, sozinho, não comprova consumo. O ID da página do talento não comprova o ID do buff dos ecos no cliente. O registro separado de [Echo of Command, 1311703](https://www.wowhead.com/forever/spell=1311703/echo-of-command) identifica o buff usado na leitura de ecos; a leitura real ainda exige validação no cliente.
- [Sacred Arbiter](https://www.wowhead.com/forever/spell=1311087/sacred-arbiter): tooltip confirma aumento de 20% em Holy Strike e renovação dos efeitos de Judgement no alvo. Só aplicar essa expectativa quando o personagem tiver o talento.
- [Vengeance](https://www.wowhead.com/forever/spell=20049/vengeance): página adicional localizada. O overview atual descreve cinco acúmulos, enquanto o guia antigo de nível 30 descreve três. Conferir o buff real antes de estabelecer um limite.
- Champion of the Light aparece como 3/3 na página de atributos e 5/5 na tabela atual de leveling. Essa tabela também lista três níveis para Precision, mas escreve 2/2. Registrar como inconsistências editoriais, sem reconstruir uma árvore exata por suposição. Fontes: páginas de atributos e leveling acima.

## Proposta inicial do addon

O usuário confirmou os três contextos e pediu um perfil ativo. A primeira implementação usa seleção manual de Leveling, Dungeon ou Raid, salva por personagem. Cada perfil define cooldowns acompanhados e orientações/preparação. Isso não representa troca de talentos ou equipamento.

Começar por um painel pequeno e móvel para acompanhar o selo ativo e a mecânica de ecos, com lembretes de habilidades prontas e mana. Preparação de Crusader pode ser um lembrete separado para lutas longas. O modo de área pode começar com seleção manual, evitando estimativas imprecisas de inimigos próximos.

Para o ciclo de selos, distinguir quatro situações: acumular em Command; avisar a troca; aguardar o ataque que consome os ecos em Righteousness; avisar o retorno. Atualizar esse estado a partir de evidência disponível no cliente, evitando assumir que toda troca ou ataque resulta em consumo.

Não colocar uma troca obrigatória de selo em uma lista que sempre exige Command ativo: isso poderia fazer o aviso mandar voltar antes de gastar os ecos. Essa é uma consequência de implementação extraída da mecânica, não uma prioridade adicional publicada pelo guia.

Antes de codificar a integração, confirmar cliente/build, idioma, habilidades/talentos do personagem e disponibilidade das APIs necessárias. O repositório estava vazio na inspeção inicial; não existem callers, testes, fixtures ou configurações anteriores para adaptar. A primeira implementação precisará de manifesto do addon, Lua, instruções de instalação e um teste pequeno do ciclo de selos.

Ficam para depois: avaliador de equipamentos, catálogo de BiS, árvores de talentos interativas e suporte completo a Shockadin/PvP. A pesquisa cobre essas páginas, mas elas não precisam virar funcionalidades da primeira versão.

## Verificação necessária no jogo

Validar leitura de selos/ecos e consumo após acerto, erro/esquiva, expiração, troca de alvo e fim de combate. Conferir personagem sem Unsealed Wrath, habilidade ainda não aprendida, cooldown, GCD, mana insuficiente e alvo inválido. Validar idioma e carregamento no cliente real antes de declarar o addon compatível.

Status: o registro original desta pesquisa antecede a implementação. Selos, abertura Crusader, ecos, preparação e o motor de combate já foram implementados; o estado atual e as validações no jogo estão no [roadmap](roadmap.md). As instruções de instalação e os limites estão no README.
