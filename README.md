# Argos

**Acompanhamento semanal das fichas de meningite do SINAN**

Na mitologia grega, Argos Panoptes era o gigante de cem olhos que nunca dormia
por inteiro: alguns olhos sempre ficavam abertos, vigiando. O Argos faz o mesmo
com a base de meningites. Toda semana ele percorre as fichas e reúne, numa única
planilha Excel, as que têm pendências ou inconsistências de preenchimento. Assim
a equipe deixa de procurar e corrigir caso a caso.

Faz parte da família de ferramentas da vigilância das meningites do CVE/SES-SP,
ao lado do [Mnemos](https://github.com/G-Vian/mnemos_resp), que consulta a base
e guarda a memória das versões antigas de cada ficha.

## Como usar

1. Dê dois cliques no `Argos.bat`, ou no atalho "Argos" da Área de Trabalho.
2. Na primeira vez, o `.bat` procura o R instalado no computador e instala os
   pacotes que faltarem. Isso pode levar alguns minutos.
3. Enquanto trabalha, o console mostra o olho do Argos, desenhado em braille. No
   Windows 10, o desenho só aparece certo com a fonte Cascadia Mono, que vem
   junto com o Argos.
4. Ao terminar, a planilha fica na pasta do Argos na rede da Divisão. Todas as
   saídas ficam nessa pasta.

### Atalho na Área de Trabalho

O `Criar_atalho_Argos.bat` cria um atalho "Argos" com o ícone `argos.ico`. Basta
rodar uma vez, e ele funciona de qualquer pasta:

- se houver um `Argos.bat` na mesma pasta, o atalho abre esse;
- se não houver, abre o da pasta oficial do Argos na rede.

## Requisitos

- Windows;
- R 4.x instalado (os pacotes o próprio `.bat` instala);
- acesso à unidade de rede da Divisão, onde ficam a base e a pasta do Argos.

## Arquivos

| Arquivo | Para que serve |
| --- | --- |
| `Argos.bat` | Abre o Argos: acha o R, instala os pacotes e roda o script. |
| `argos.R` | Script principal. Ele contém caminhos da rede interna: se estiver neste repositório, mantenha o repositório privado. |
| `Criar_atalho_Argos.bat` | Cria o atalho "Argos" na Área de Trabalho. |
| `argos.ico` | Ícone do atalho. |

## Sigilo

As planilhas que o Argos gera e o histórico entre as rodadas
(`argos_historico.rds`) têm **dados nominais de pacientes**. Eles ficam só na
pasta da rede e **nunca** devem ser enviados a este repositório. A planilha de
exemplo, com dados fictícios, pode ser publicada.

## Autoria e licença

Autor: **Gabriel Vinicius Vian**, Divisão de Doenças de Transmissão
Respiratória, CVE/CCD/SES-SP, 2026.

Todos os direitos reservados. As condições de uso estão em [LICENSE](LICENSE).

Para citar:

> Vian, G. V. (2026). *Argos: acompanhamento semanal das fichas de meningite*
> [programa de computador]. https://github.com/G-Vian/argus_resp
