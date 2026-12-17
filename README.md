# Mandinga's Rotational Reminders

## English

A collection of class- and specialization-specific rotation reminders for World of Warcraft Retail.

Settings, tooltips, and custom text-to-speech phrases follow your Retail client language.

Open **Options → AddOns → Mandinga's Rotational Reminders** or type `/mrr` to open the main settings page. Open your class subpage to configure class reminders. Each reminder has an **In combat only** checkbox, which is off by default. Audio reminders default to localized text-to-speech (TTS). The sound picker includes the Cooldown Manager catalog when available. Sound effects play through **Gameplay SFX**.

On the main page, **Force combat only** restricts all reminders to combat. With it off, the default, each reminder follows its own setting.

Under **Audio**, **Duplicate non-TTS sounds** plays two simultaneous copies of each alert sound effect for extra volume. It is enabled by default. Text-to-speech plays once per alert.

### Available reminders

#### Subtlety Rogue

When `Shadow Dance` ends while `Shadow Blades` is still active, the addon plays the selected alert once. If either buff’s state is unavailable, the reminder stays quiet.

#### Assassination Rogue

Plays an alert once before the `Improved Garrote` buff expires. Set the lead time from 0.5 to 5 seconds on the **Rogue** subpage. The slider shows seconds, with a default of `1.5 s`. If the game hides the aura timer, the reminder estimates the remaining time from the six-second window after leaving `Stealth`. The text-to-speech choices use the localized spell names `Improved Garrote` (default) and `Garrote`.

#### Outlaw Rogue

- `Roll the Bones` alerts before the buff expires while the spell is ready. Set the lead time from 0.5 to 5 seconds on the **Rogue** subpage. It defaults to 2 seconds. If Retail hides the timer, the addon estimates it from your `Roll the Bones` and `Keep It Rolling` casts. On recharge or combat entry, it alerts if the spell is ready and you have no active roll, a stage 1 roll, or a stage 2 roll with `Loaded Dice` active. **Alert on combat entry** is enabled by default. Set **Combat entry delay** from 0 to 5 seconds, with a default of 0. Leaving combat cancels a pending entry alert. The sound picker also offers the spell’s cast sound at boosted volume.
- `Keep It Rolling` alerts when the spell is ready and you have a stage 3 or 4 roll. It checks when the spell finishes recharging, when a new roll is applied, and when you enter combat. Set **Combat entry delay** from 0 to 5 seconds, with a default of 0. Leaving combat cancels a pending entry alert. The sound picker also offers the Jackpot sound from the Liberation of Undermine tier sets.
- `Preparation` checks after you cast `Adrenaline Rush`, `Killing Spree`, or `Blade Rush`. It alerts if `Preparation` is ready and all three spells are on cooldown.
- `Blade Flurry`, `Blade Rush`, `Killing Spree`, and `Adrenaline Rush` each have a reminder that plays when the ability comes off cooldown, including when `Preparation` resets it.

In English, `Roll the Bones` and `Keep It Rolling` offer the short text-to-speech phrases “Roll” and “Jackpot” in their sound pickers. A stage-based alert can play later in the same roll if Retail exposes the stage after the trigger.

#### Warlock

On the **Warlock** subpage, **Pet health** is a visual-only warning for Warlocks with `Infernal Beneficiary`. It displays “!!!HEAL YOUR PET!!!” above the `Drain Life` icon while your summoned pet is below the threshold, including when Retail treats pet health as secret. The default threshold is **30%**, adjustable from 1% to 99%. **Scale** resizes the text and icon together from 50% to 300% and defaults to **100%**.

#### Destruction Warlock

- `Havoc` has separate reminders for when the spell becomes ready, when the debuff is applied, and when it ends. The ready alert is for castable `Havoc`. Manual applications are tracked on enemy nameplates and your current target.
- With `Mayhem` selected, the application and expiration reminders track the temporary `Mayhem` buff on you. Enable **Alert on Mayhem refresh** under the application reminder to replay its alert when a proc refreshes an active effect. The refresh option is off by default.
- The application and expiration reminders offer optional TTS phrases that append **UP** or **DOWN** to the localized name of `Havoc`.

#### Vengeance Demon Hunter

`Fiery Brand` alerts once when its damage reduction buff on you ends, even if the damage-over-time effect remains on an enemy.

### Cooldown Manager setup

The class settings show which auras may need tracking based on Retail’s aura secrecy rules. Add those auras to a visible **Tracked Buffs** or **Tracked Bars** section before combat. The addon reads these trackers automatically when Retail hides aura data.

| Reminder | Track in the Cooldown Manager | What it covers |
| --- | --- | --- |
| `Shadow Dance` | **Both** `Shadow Dance` and `Shadow Blades` | Reads the active state of both buffs. |
| `Roll the Bones` | `Roll the Bones` | Checks whether a roll is active, including for the expiry alert, and identifies its stage for reroll alerts. |
| `Roll the Bones` (stage 2 alert) | Also track `Loaded Dice` to cover stage 2 | Confirms `Loaded Dice` is active for the recharge and combat-entry checks. |
| `Keep It Rolling` | `Roll the Bones` | Detects a stage 3 or 4 roll. |
| `Improved Garrote` and `Preparation` | None | Both reminders work with the Cooldown Manager disabled. |
| `Blade Flurry`, `Blade Rush`, `Killing Spree`, and `Adrenaline Rush` | None | Their cooldown reminders work with the Cooldown Manager disabled. |
| `Havoc` (ready) | None | Reads the cooldown of castable `Havoc`. |
| `Havoc` (applied and expired) | `Havoc` if Retail hides the debuff, or `Mayhem` if it hides the player buff | The `Havoc` tracker covers your current target. The `Mayhem` tracker covers procs and refreshes when their updates are visible. |
| `Fiery Brand` | `Fiery Brand` if Retail hides the player buff | Reads the tracked aura's unit to detect when your defensive buff ends. |

Roll stage detection can use the tracked bar’s exact localized result name or an original icon unique to that stage. If you customize the bar, use the localized result name as the entire label to keep the text fallback working.

### Tips

If several TTS reminders from this addon, other addons, or the Cooldown Manager trigger together, announcements may overlap or be cut off. Use sound effects for some reminders to reduce simultaneous speech.

## Português (Brasil)

Uma coleção de lembretes de rotação por classe e especialização para World of Warcraft Retail.

As configurações, as dicas de interface e as frases personalizadas de texto em fala seguem o idioma do seu cliente Retail.

Abra **Opções → AddOns → Mandinga's Rotational Reminders** ou digite `/mrr` para abrir a página principal de configurações. Na subpágina da sua classe, você pode configurar os lembretes da classe. Cada lembrete tem a opção **Apenas em combate**, desativada por padrão. Os lembretes sonoros usam texto em fala (TTS) no idioma do cliente por padrão. O seletor inclui o catálogo do Gerenciador de Recarga quando disponível. Os efeitos sonoros usam a categoria **Gameplay SFX**.

Na página principal, **Forçar apenas em combate** faz com que todos os lembretes toquem apenas em combate. Quando a opção está desativada, como vem por padrão, vale a configuração de cada lembrete.

Em **Áudio**, a opção **Duplicar sons sem TTS** toca duas cópias simultâneas do efeito sonoro de cada aviso para aumentar o volume. A opção vem ativada por padrão. O texto em fala toca uma vez por aviso.

### Lembretes disponíveis

#### Ladino de Subterfúgio

Quando `Dança das Sombras` termina e o efeito de `Lâminas Sombrias` permanece ativo, o addon toca o aviso escolhido uma vez. Se o estado de algum dos efeitos estiver indisponível, o aviso fica em silêncio.

#### Ladino de Assassinato

Toca um aviso uma vez antes de terminar o efeito de `Garrote Aprimorado`. Ajuste a antecedência de 0,5 a 5 segundos na subpágina **Ladino**. O controle exibe o tempo em segundos, com valor padrão de `1,5 s`. Se o jogo ocultar o temporizador do efeito, o lembrete estima o tempo restante usando a janela de seis segundos após sair de `Furtividade`. As opções de texto em fala usam os nomes localizados de `Garrote Aprimorado` (padrão) e `Garrote`.

#### Ladino Fora da Lei

- `Golpe de Sorte` avisa antes de o efeito terminar quando a habilidade está pronta. Ajuste a antecedência de 0,5 a 5 segundos na subpágina **Ladino**. O padrão é de 2 segundos. Se o Retail ocultar o temporizador, o addon estima o tempo a partir das ativações de `Golpe de Sorte` e `Sorte Grande`. Ao terminar a recarga ou ao entrar em combate, avisa se a habilidade estiver pronta e você estiver sem efeito ativo, no estágio 1 ou no estágio 2 com o bônus de `Dados Viciados` ativo. **Avisar ao entrar em combate** vem ativado por padrão. Ajuste **Atraso ao entrar em combate** de 0 a 5 segundos, com valor padrão de 0. Sair de combate cancela o aviso de entrada que estiver pendente. O seletor também oferece o som da habilidade com volume reforçado.
- `Sorte Grande` avisa quando a habilidade está pronta e você tem um resultado de `Golpe de Sorte` no estágio 3 ou 4. O lembrete verifica essas condições ao terminar a recarga, ao obter um novo resultado e ao entrar em combate. Ajuste **Atraso ao entrar em combate** de 0 a 5 segundos, com valor padrão de 0. Sair de combate cancela o aviso de entrada que estiver pendente. O seletor também oferece o som de jackpot dos conjuntos de classe da Libertação da Inframina.
- `Preparação` verifica as recargas após você usar `Adrenalina`, `Matança` ou `Ímpeto da Lâmina`. Avisa se `Preparação` estiver pronta e as três habilidades estiverem em recarga.
- `Rajada de Lâminas`, `Ímpeto da Lâmina`, `Matança` e `Adrenalina` têm lembretes individuais que tocam quando a habilidade fica disponível, inclusive quando `Preparação` zera a recarga.

Em português do Brasil, `Golpe de Sorte` e `Sorte Grande` oferecem as frases curtas “Role” e “Jackpot” no seletor de sons. Se o Retail revelar o estágio com atraso, o aviso ainda pode tocar durante a mesma rolagem.

#### Bruxo

Na subpágina **Bruxo**, **Vida do ajudante** é um aviso exclusivamente visual para bruxos com o talento `Usufruto Infernal`. Exibe “!!!HEAL YOUR PET!!!” acima do ícone de `Drenar Vida` enquanto a vida do ajudante invocado estiver abaixo do limite, inclusive quando o Retail ocultar esse valor. O limite padrão é **30%** e pode ser ajustado de 1% a 99%. A opção **Escala** redimensiona o texto e o ícone juntos de 50% a 300%, com valor padrão de **100%**.

#### Bruxo de Destruição

- `Devastação` tem lembretes separados para quando o feitiço fica disponível, quando o efeito é aplicado e quando termina. O aviso de disponibilidade é para a versão que você lança. As aplicações manuais são rastreadas nas placas de identificação inimigas e no seu alvo atual.
- Com `Massacre` selecionado, os lembretes de aplicação e término acompanham o bônus temporário de `Massacre` em você. Ative **Avisar ao renovar Massacre** abaixo do lembrete de aplicação para repetir o aviso quando o bônus ativo for renovado. Essa opção vem desativada.
- Os lembretes de aplicação e término oferecem frases opcionais de texto em fala que acrescentam **UP** ou **DOWN** ao nome localizado de `Devastação`.

#### Caçador de Demônios de Vingança

`Marca Ardente` avisa uma vez quando o bônus de redução de dano em você termina, mesmo que o efeito de dano periódico continue em um inimigo.

### Configuração do Gerenciador de Recarga

As subpáginas de classe indicam quais efeitos podem precisar de rastreamento de acordo com as regras do Retail sobre dados ocultos. Adicione esses efeitos a uma seção visível de **Bônus Rastreados** ou **Barras Rastreadas** antes de entrar em combate. O addon consulta essas entradas automaticamente quando o Retail oculta os dados dos efeitos.

| Lembrete | O que rastrear no Gerenciador de Recarga | O que o addon verifica |
| --- | --- | --- |
| `Dança das Sombras` | **Ambos** os bônus, `Dança das Sombras` e `Lâminas Sombrias` | Verifica se cada um dos dois bônus está ativo. |
| `Golpe de Sorte` | `Golpe de Sorte` | Confirma se há uma rolagem ativa, inclusive para o aviso de expiração, e identifica o estágio para os avisos de nova rolagem. |
| `Golpe de Sorte` (aviso no estágio 2) | Rastreie também `Dados Viciados` para cobrir o estágio 2 | Confirma que `Dados Viciados` está ativo nas verificações de recarga e de entrada em combate. |
| `Sorte Grande` | `Golpe de Sorte` | Identifica uma rolagem no estágio 3 ou 4. |
| `Garrote Aprimorado` e `Preparação` | Nenhum | Os dois lembretes funcionam com o Gerenciador de Recarga desativado. |
| `Rajada de Lâminas`, `Ímpeto da Lâmina`, `Matança` e `Adrenalina` | Nenhum | Os lembretes de recarga funcionam com o Gerenciador de Recarga desativado. |
| `Devastação` (disponibilidade) | Nenhum | Lê a recarga da versão lançada de `Devastação`. |
| `Devastação` (aplicação e término) | `Devastação` se o Retail ocultar o efeito no inimigo, ou `Massacre` se ocultar o bônus no jogador | O rastreador de `Devastação` acompanha seu alvo atual. O de `Massacre` acompanha ativações e renovações quando essas atualizações estão visíveis. |
| `Marca Ardente` | `Marca Ardente` se o Retail ocultar o bônus no jogador | Verifica em quem está o efeito rastreado para detectar o fim do seu bônus defensivo. |

Para identificar o estágio da rolagem, o addon pode usar o nome localizado exato do resultado na barra rastreada ou um ícone original exclusivo daquele estágio. Se personalizar a barra, use apenas o nome localizado do resultado no texto para manter essa forma de identificação.

### Dicas

Quando vários lembretes com TTS deste addon, de outros addons ou do Gerenciador de Recarga disparam juntos, as falas podem se sobrepor ou ser interrompidas. Use efeitos sonoros em alguns lembretes para reduzir a sobreposição.
