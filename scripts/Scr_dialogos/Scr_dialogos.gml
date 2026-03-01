function scr_finais(){


if global.capitulo==0{
return @"Há dois anos, o 'Incidente Intermundos' rasgou o céu com portais misteriosos. Aqueles que atravessaram as fendas e conseguiram retornar ganharam habilidades extraordinárias, tornando-se os primeiros Rifters.

Para controlar essa nova força, o governo fundou a Organização Épsilon, que criou a Academia Nexus: um centro de treinamento de Rifters em soldados de elite. 

Porém, enquanto a Épsilon tenta manter a ordem, grupos como a Gangue Ruptura surgem nas ruas, provando que o poder dos portais é tão instável quanto perigoso. Entre o dever militar e a liberdade das ruas, uma pergunta permanece: o que realmente veio do outro lado dos portais?";

}

if global.capitulo==1
	return "Após ir em busca de sua amiga Iris, que foi raptada por uma organização chamada Gangue Ruptura, Raimundo encontrou o sequestrador chamado Bubble, mas teve que enfrentar uma Rifter Completa e acabou sendo derrotado e ficando inconsciente, sendo levado para o covil junto com Iris."
	
else if global.capitulo==2
	return "Depois de ter sido raptada, Iris acordou e encontrou Raimundo no covil da Gangue Ruptura, juntos enfrentaram o chefe deles Shade, mas mesmo assim não conseguiram derrotar ele juntos, entretanto o professor Bopi chegou e conseguiu fazer os vilões recuarem por agora, mas algo ainda não está certo, Bopi está preocupado com toda a situação."
	
else if global.capitulo==3
	return "Após ser alertado do sequestro de Iris por Raimundo, Bopi foi atrás de Vorath e conseguiu salvar os seus alunos dos vilões, entretanto eles fugiram por um portal para algum outro lugar desconhecido.\n\nDepois de explicar toda a situação a Raimundo e Iris, Bopi levará eles até a base da Épsilon, onde poderão encontrar Lisa, chefe da organização, para entender melhor a situação toda"
	
if global.capitulo == 4
    return "Transformada pelo vazio de outra dimensão em um ser de gelo, Frosty encontrou em Shade a única promessa de cura. Ao lado de seu irmão Bubble, ela se tornou o braço direito da Gangue Ruptura, acreditando que a ressurreição de Vorath é sua única chance de recuperar a humanidade perdida. O preço de sua salvação, porém, foi a captura de Raimundo e Iris, agora usados como energia vital para a iminente travessia da entidade chamada Vorath";
	
else if global.capitulo==5
	return "Os motivos são revelados... Bubble e Frosty estão na Gangue Ruptura, apenas para tentar recuperar a humanidade perdida por Frosty, irmã de Bubble.\n\nShade os manda capturar 2 Rifters poderoso para que possam ser utilizados de canalizadores para trazer Vorath ao nosso mundo, e eles completam com sucesso sua missão, trazendo os mais poderosos da Academia Nexus, Raimundo e Iris"
	
else if global.capitulo == 6
    return "Kael Burns, codinome K-Bum, operou nas sombras da Gangue Ruptura para frustrar os planos de Vorath. Após sobreviver ao colapso do covil, ele retornou à base da Épsilon junto com Raimundo, Iris e Bopi, apenas para encontrar sua mãe, Lisa, possuida por Vorath que eles tentavam deter. Com a base em ruínas e um portal colossal se abrindo no céu, a guerra atingiu seu ápice: o anjo Vorath está vindo!";

else if global.capitulo == 7
    return "Consumido pelo luto, Shade encontrou no anjo Vorath a resposta definitiva para o sofrimento humano. Como líder da Gangue Ruptura, ele orquestrou o caos, manipulando outros Rifters sob a promessa de uma cura global. Ao corromper a chefe da Épsilon Lisa e preparar o portal final, Shade não vê destruição, mas a libertação definitiva de um mundo que, para ele, só serviu para lhe causar dor";

else if global.capitulo == 8
    return "Fundadora da Épsilon e diretora da Academia Nexus, Lisa dedicou sua vida a proteger o mundo contra as fendas dimensionais. Dividida entre o dever de liderar a defesa global e o medo constante pela segurança de seu filho Kael, ela montou a última linha de defesa em sua própria base. Contudo, sua bravura foi superada pelo poder de Vorath: ao confrontar a entidade para impedir a abertura do portal, Lisa foi consumida, tornando-se uma serva para o plano final que selou o destino da humanidade."

else if global.capitulo == 9
    return "Originalmente uma entidade de luz pura que buscou resgatar Shade de sua angústia, Vorath viu sua intervenção transformar-se na catástrofe que rasgou o véu dos mundos: o Incidente Intermundos. Ao expor-se à realidade humana, ele foi gradualmente envenenado pela maldade, pelo ódio e pela ganância que encontrou em seu novo lar. Corrompido pela própria humanidade que tentou salvar, o anjo tornou-se uma divindade distorcida, convencido de que o único caminho para extinguir o sofrimento é o fim de toda a existência."
	
else if global.capitulo == 10 {
    return "No confronto final, Raimundo derrotou Vorath, dissipando sua influência e encerrando a ameaça que assolava o mundo. Com a energia Rift agora contida e enfraquecida, a humanidade iniciou uma longa reconstrução. Enquanto a Épsilon permaneceu como a organização de monitoramento e proteção global, a Academia Nexus que foi fundada por ela tornou-se um refúgio essencial onde os Rifters aprendem a controlar seus dons em segurança. Shade seguiu um caminho isolado de reabilitação, Lisa e Kael consolidaram a paz sob a Épsilon, e o grupo de Raimundo tornou-se o elo de união entre a sociedade e os Rifters, garantindo que o legado do Incidente servisse como uma lição definitiva de convivência e esperança para o futuro."
}
	
else if global.capitulo == 11 {
    return "Meses depois da queda de Vorath, o grupo organizou um dia de folga na Praia de Cristal. Entre partidas competitivas de vôlei (onde K-Bum quase causou um curto-circuito), a construção de castelos de areia ultra-tecnológicos, corridas de bóia sob a supervisão constante de K-Bum sobre Shade e uma guerra épica de água, o grupo finalmente teve a chance de ser apenas jovem novamente. Foi um momento necessário de descompressão, provando que, após as cicatrizes da guerra, a risada é a melhor forma de reconstruir a esperança e fortalecer os laços que os mantêm unidos."
}
	
}


function Scr_dialogos(){

global.nivel_2=ceil(1+(global.lutas/2))

if global.capitulo>6
	global.nivel_2++

//1 - Raimundo
if global.capitulo==1{
global.personagem_1=1

if global.lutas==1{												global.personagem_2=3			dialogos = [
    [1, 1, "Mais um dia se iniciando.... hora de ir para a escola! Será que alguma coisa interessante vai acontecer por lá?"],
    [1, 1, "* Se arruma e sai de casa até o caminho para a escola"],
    [2, 3, "Bom dia! Está indo para a escola?"],
    [1, 1, "Bom dia Iris, estou sim, você também?"],
	[2, 3, "Estou, mas ainda vou fazer uma coisa antes, pode ir na frente, logo logo eu chego"],
	[2, 3, "A propósito, hoje vai ter um teste de resistência, que tal um aquecimento?"]
];
}

if global.lutas==2{		foto_1 = 1			foto_2 = 3			global.personagem_2=2			dialogos = [
    [2, 3, "Caramba... eu realmente não consigo te vencer! Qual é o seu segredo?"],
    [1, 1, "Acho que é apenas algo natural. Meu corpo se adaptou bem aos Rifts desde que tudo começou há 2 anos"],
    [2, 3, "Entendi, acho que eu preciso treinar muito ainda para me adaptar as novas habilidades que ganhamos"],
    [2, 3, "De qualquer forma, é melhor você ir logo senão eu vou acabar te atrasando! Até mais!"],
	[2, -1, ""],
	[1, 1, "A Iris é uma boa pessoa, tomara que ela não se atrase muito também"],
	[1, 1, "* Vai até a Academia Nexus, um tipo de escola de Rifters criada para aprimorar as habilidades dos Rifters no Brasil"],
	[1, 1, "Que sorte, consegui chegar a tempo!"],
	[2, 2, "Todos sentados, vamos começar nosso teste de resistência em alguns minutos, alguém se candidata para ser o primeiro?"],
	[1, 1, "~ O Bopi é um ótimo professor, ele sempre nos ensina sobre como controlar nossos poderes e sobre o que sabemos do Incidente Intermundos"],
	[2, 2, "Raimundo, você me parece muito distante, sobre o que você está pensando?"],
	[1, 1, "Ah, desculpe professor! Estava um pouco distraido"],
	[2, 2, "Nesse caso, você não se importaria de ser o primeiro a participar do nosso teste de resistência, correto? levante-se por favor"],
]}

if global.lutas==3{		foto_1 = 1			foto_2 = 2			global.personagem_2=6			dialogos = [
    [2, 2, "Teste de resistência finalizado com sucesso!"],
    [1, 1, "Dessa vez foi realmente mais complicado que o normal, acho que me cansei um pouco de manhã com a Iris"],
    [2, 2, "Você melhorou bastante nesses ultimos meses, consigo sentir sua adaptação às novas habilidades Rifter, logo você poderá ser de grande ajuda"],
    [1, 1, "~ Uma organização chamada Épsilon, foi fundada após o Incidente Intermundos, com o objetivo de treinar combatentes na guerra contra os invasores"],
    [1, 1, "~ Um dos seus feitos foi a criação da Academia Nexus que estou agora aprendendo sobre minhas habilidades e como posso controlar elas"],
	[1, -1, ""],
	[2, 2, "Vamos continuar nossa aula... Como vocês sabem, um Rifter é um ser humano que atravessou um portal de outro mundo e acabou adquirindo habilidades únicas com isso"],
	[2, 2, "Esses portais apareceram no nosso mundo há dois anos e em diversos lugares, esse dia foi conhecido como Incidente Intermundos"],
	[2, 2, "Acredita-se que algum tipo de criatura tenha tentado invadir nosso mundo através desses portais, mas que alguma coisa pode ter dado errado"],
	[2, 2, "Alguns humanos sofreram mutações irreversíveis e outros não foram encontrados, possívelmente ficaram presos no outro lado do portal..."],
	[2, -1, ""],
	[1, 1, "Finalmente a aula de hoje acabou, mas eu não vi a Iris chegando, nem mesmo atrasada, será que aconteceu alguma coisa com ela? é melhor eu tentar dar uma olhada"],
	[1, 1, "* Sai da aula correndo e começa a olhar nos corredores das salas em busca da Iris mas não encontra nada"],
	[1, 1, "* Vai para fora da Academia Nexus e acaba esbarrando em uma pessoa"],
	[2, 6, "Ei! Olha pra onde anda, não queremos causar uma explosão atoa!"],
	[1, 1, "Quem é você? você não parece estudar aqui, mas sinto uma energia estranha, você é um Rifter?"],
	[2, 6, "Caramba, que incrível! Então você realmente consegue sentir a energia nas pessoas, que explosivo!"],
	[2, 6, "Vamos ver se você é realmente tão bom quanto dizem, e se realmente vale o tempo da Gangue Ruptura"],	
]}

if global.lutas==4{		foto_1 = 1			foto_2 = 6			global.personagem_2=5			dialogos = [
	[2, 6, "Estou surpreso, você realmente me detonou!"],	
	[1, 1, "Agora me diga, quem é você e o que está fazendo aqui! E o que é a Gangue Ruptura?"],
	[2, 6, "Estou apenas seguindo ordens meu caro, nada pessoal! Bubble me pediu para vir aqui encontrar e levar algum Rifter poderoso para ele, e acho que acabei de encontrar!"],
	[1, 1, "Bubble? quem é esse? outro membro da Gangue Ruptura? espera, levar? foram vocês que pegaram a Iris?"],
	[2, 6, "Você fala de uma garota meio colorida e alegre? acho que o Bubble estava com ela!, ele levou ela para o nosso covil"],
	[1, 1, "O que? seus desprezíveis! Me diga agora onde ela está!"],
	[2, 6, "Calma calma amigo, não precisa detonar comigo, deixa eu lhe dar uma pequena dica, ele correu para aquela direção ali com ela! E logo ele vai..."],
	[1, 1, "* Corre na direção apontada sem pensar duas vezes sem nem continuar ouvindo o resto do que foi dito"],
	[2, -1, ""],
	[1, 1, "Iris eu já estou indo, me aguarde! Irei te resgatar com toda certeza!"],
	[1, 1, "* Após correr durante 5 minutos, encontra o Professor Bopi"],
	[2, 2, "Raimundo, o que houve? nunca te vi tão ofegante assim, aconteceu alguma coisa?"],
	[1, 1, "Professor, a Iris foi sequestrada! Por favor chame por ajuda"],
	[2, 2, "Você tem certeza disso? irei chamar as autoridades o mais rápido o possível!"],
	[1, 1, "Eu agradeço professor! Estou indo atrás dos culpados"],
	[2, 2, "Tenha muito cuidado! Mesmo você sendo um dos meus melhores alunos, ainda é apenas uma criança!"],
	[2, -1, ""],
	[1, 1, "* Continua correndo por um tempo até encontrar Bubble carregando Iris desmaiada"],
	[2, 5, "Droga, parece que eu fui interceptado, agora não tenho escolha além de lutar"],
	[1, 1, "Seu.... você vai me pagar! Devolva minha amiga a Iris!"],
]}

if global.lutas==5{		foto_1 = 1			foto_2 = 5			global.personagem_2=4			dialogos = [
	[2, 5, "Caramba, ele é muito forte mesmo, meus golpes quase não fizeram efeito nele, é mais difícil capturar ele do que essa mulher aqui"],
	[1, 1, "Você não tem mais escapatória! Devolva a Iris e se renda agora, seu Rifter traiçoeiro!"],
	[2, 5, "Frosty, agora é com você!"],
	[2, 4, "* Aparece do chão em uma poça de água e se materializa"],
	[2, 4, "Me chamou Bubble?"],
	[1, 1, "O que? uma Rifter completa? eu nunca vi uma assim pessoalmente antes!"],
	[2, 5, "Frosty, acabe com ele e depois leve ele para o nosso mestre, ele deve ser bastante útil para o plano dele, eu vou ir na frente e levar a garota"],
	[2, 4, "Tudo bem, vou acabar com ele agora mesmo!"],
	[1, 1, "Isso é o que nós vamos ver agora! Eu vou acabar isso!"],
	[2, 4, "Você não sabe do que fala garoto... sinto pelo que vou fazer agora!"],
]}

if global.lutas==6{		foto_1 = 1			foto_2 = 4			global.personagem_2=4			dialogos = [
	[1, 1, "Por favor... me devolvam... a Iris..."],
	[2, 4, "Sinto muito, ela agora vai estar com o nosso mestre, e logo logo você também estará"],
	[1, 1, "Iris... não fui capaz de te proteger..."],
	[1, 1, "* Desmaia"],
	[2, 4, "Agora vou levar você até o meu mestre, isso logo logo estará acabado, e eu finalmente..."],
	[2, 4, "Finalmente vou poder voltar ao normal..."],

]

global.lutas=-1}
}

//2 - Iris
if global.capitulo==2{ global.personagem_1=3

if global.lutas==1{
    global.personagem_2 = 1
    dialogos = [

    [1, 3, "Desde o Incidente Intermundos, tudo ficou diferente."],
    [1, 3, "Portais surgiram... pessoas desapareceram... e alguns de nós mudaram."],
    [1, 3, "Eu me tornei uma Rifter."],
    [1, 3, "Mas Raimundo... ele parece ter nascido para isso."],
    [2, 1, "* Aparece na frente de Iris"],
    [1, 3, "Bom dia! Está indo para a escola?"],
    [2, 1, "Bom dia Iris, estou sim, você também?"],
	[1, 3, "Estou, mas ainda vou fazer uma coisa antes, pode ir na frente, logo logo eu chego"],
	[1, 3, "A propósito, hoje vai ter um teste de resistência, que tal um aquecimento?"],
    [2, 1, "Você ainda não desistiu de tentar me vencer, né?"],
    [1, 3, "Se eu desistir de te vencer, posso acabar não ficando mais forte"],
    [2, 1, "Então vem. Eu não vou pegar leve."],
    [1, 3, "É assim que eu gosto."]
];
}

if global.lutas==2{ 
    global.personagem_2 = 4
    dialogos = [

    [1, 3, "* Após a batalha, observa Raimundo ir embora na direção da Academia"],
    [1, 3, "Ele realmente está ficando mais forte..."],
    [1, 3, "Preciso treinar mais... preciso acompanhar ele."],
    [2, 5, "SOCORRO! ALGUÉM AJUDA! UMA CRIANÇA ESTÁ EM PERIGO!"],
    [1, 3, "O quê?! Onde?!"],
    [2, 5, "Ali na esquina! Ela caiu e não consegue se levantar!"],
    [1, 3, "Calma! Eu já estou indo!"],
    [1, 3, "* Corre sem pensar duas vezes"],
    [1, 3, "Ei! Está tudo bem-"],
    [2, -1, "* A criança começa a se desfazer em água"],
    [1, 3, "... isso é..."],
    [2, 4, "* Se materializa atrás dela"],
    [2, 4, "Desculpa, querida."],
    [2, 4, "Mas você caiu na armadilha mais idiota do mundo."],
    [1, 3, "Vocês usaram uma criança como isca?!"],
    [2, 4, "Nós usamos o que funciona.. agora venha com a gente! Senão te levaremos a força!"]
];
}

if global.lutas==3{ foto_1 = 1			foto_2 = 4
    global.personagem_2 = 5
    dialogos = [

    [1, 3, "Droga... ela é mais forte do que parece..."],
    [2, 4, "Você é um tanto habilidosa. Eu admito."],
    [2, 5, "* Surge caminhando lentamente"],
    [2, 5, "Mas habilidade não é o suficiente."],
    [1, 3, "Quem são vocês?!"],
    [2, 5, "Gangue Ruptura."],
    [2, 5, "E você, Iris... é um alvo muito interessante."],
    [1, 3, "Eu não fiz nada para vocês!"],
    [2, 5, "Não é sobre o que você fez."],
    [2, 5, "É sobre o que você pode se tornar."],
    [1, 3, "..."],	
    [2, 5, "Vamos acabar com isso logo Frosty! Agora sem brincadeiras"],
];
}

if global.lutas==4{    global.personagem_2 = 7 foto_1 = 1			foto_2 = 4
    dialogos = [
	[1, 3, "Eu não tenho chances contra eles dois juntos..."],	
    [2, 4, "* Congela parcialmente os movimentos de Iris"],
    [1, 3, "Meu corpo... não está respondendo..."],
    [2, 5, "Relaxe. Nosso líder vai explicar tudo."],
    [1, -1, "* Perde a consciência"],
    [2, 5, "Vamos Frosty, vamos levar ela para o nosso lider"],
	[2, 5, "* Carrega o corpo de Iris"],
	[2, -1, ""],
	
    [1, 3, "...hm... onde eu estou?"],
    [1, 3, "* Correntes feitas de energia rift prendem seus braços"],
    [2, 7, "Finalmente acordou."],
    [1, 3, "Você é o líder deles?"],
    [2, 7, "Shade."],
    [2, 7, "Líder da Gangue Ruptura."],
    [1, 3, "O que vocês querem comigo?!"],
    [2, 7, "Você realmente não percebe?"],
    [2, 7, "Seu poder ressoa de forma diferente."],
    [2, 7, "É puro. Instável. Potencialmente infinito."],
    [1, 3, "..."],
    [2, 7, "Eu trabalho para alguém maior."],
    [2, 7, "O verdadeiro responsável pelo Incidente Intermundos."],
    [1, 3, "O Incidente... não foi um acidente?"],
    [2, 7, "Não."],
    [2, 7, "Foi uma tentativa de travessia."],
    [2, 7, "O nome dele é Vorath."],
    [2, 7, "E ele precisa de energia Rifter para completar sua chegada."],
    [1, 3, "Vocês estão sacrificando pessoas para isso?!"],
    [2, 7, "Sacrifício implica perda."],
    [2, 7, "Isso é evolução."]
];
}

if global.lutas==5{ foto_1 = 3			foto_2 = 1
    global.personagem_1 = 1
	global.personagem_2 = 7
    dialogos = [

    [2, 1, "Iris?!"],
    [1, 3, "Raimundo! Você também foi capturado?!"],
    [2, 7, "Dois catalisadores reunidos."],
    [2, 7, "Perfeito."],
    [1, 3, "Ele disse que estamos alimentando uma criatura chamada Vorath!"],
    [2, 1, "O que? uma criatura? como isso pode estar acontecendo?"],
    [2, 7, "Vocês ainda não entendem, mas logo saberão!"],
    [2, 7, "Vorath já está despertando, e quando isso acontecer, ele trará o caos!"],
    [2, 7, "Cada batalha de vocês... cada adaptação... fortalece o vínculo dimensional entre os dois mundos"],
    [1, 3, "Então vocês estão manipulando tudo por baixo dos panos?!"],
    [2, 7, "Eu apenas acelerei o inevitável, Vorath está sempre se alimentando do nosso mundo, e agora, vocês dois serão sua energia!"],
    [2, 1, "Iris, vamos derrotar ele juntos!"],
    [1, 3, "Juntos! Eles não podem ficar impunes!"]
];
}

if global.lutas==6{ foto_1 = 3			foto_2 = 7
    global.personagem_1 = 3
    dialogos = [

    [2, 7, "Vocês são promissores... mas ainda são imaturos."],
    [1, 3, "Ele é forte demais..."],
    [2, -1, "* Uma explosão destrói parte da parede do covil"],
    [2, 2, "Eu avisei para não enfrentarem isso sozinhos."],
    [1, 3, "Professor Bopi!"],
    [2, 7, "Interessante... a Épsilon enviou seu melhor instrutor."],
    [2, 2, "Solte meus alunos, Shade."],
    [2, 7, "Ainda não é hora do confronto final."],
    [2, 7, "Diga à Épsilon que Vorath está mais próximo do que imaginam."],
    [2, 7, "* Abre um portal instável atrás de si"],
    [2, 5, "Chefe, precisamos ir!"],
    [2, 4, "Eles estão interferindo no plano!"],
    [2, 7, "Isso ainda não acabou."],
    [1, 3, "Ele fugiu..."],
    [2, 2, "Não."],
    [2, 2, "Ele recuou."],
    [2, 2, "E quando Shade recua... significa que algo muito pior está se aproximando."],
    [2, 2, "Garotos... precisamos conversar!"],
	[2, 2, "Isso tudo é mais sério do que vocês podem imaginar, muita coisa está em jogo aqui!"],
];

global.lutas=-1}

}

//3 - Beep Bopi

if global.capitulo==3{
global.personagem_1=2
if global.lutas==1{
    global.personagem_2 = 1
    dialogos = [

    [1, 2, "Muito bem turma, concentrem-se."],
    [1, 2, "Ser um Rifter não significa apenas ter poder."],
    [1, 2, "Significa entender o que esse poder pode causar."],
    [1, 2, "O Incidente Intermundos não foi um milagre."],
    [1, 2, "Foi um alerta."],
    [2, 1, "Professor, o senhor acha que aquilo pode acontecer de novo?"],
    [1, 2, "..."],
    [1, 2, "Eu não acho."],
    [1, 2, "Eu tenho certeza."],
    [1, 2, "E é por isso que vocês precisam ficar mais fortes."],
    [1, 2, "~ Principalmente você, Raimundo..."],
	[1, 2, "Raimundo, você me parece muito distante, sobre o que você está pensando?"],
	[2, 1, "Ah, desculpe professor! Estava um pouco distraido"],
	[1, 2, "Nesse caso, você não se importaria de ser o primeiro a participar do nosso teste de resistência, correto? levante-se por favor"],
	[1, 2, "~ Mesmo sendo o melhor da turma, não posso deixar ele relaxar, porque ele possui muita energia e precisa saber como utilizar corretamente"],
	
];
}

if global.lutas==2{
    global.personagem_2 = 8
    dialogos = [

    [1, 2, "* Após o teste de resistência"],
    [1, 2, "Muito bem, excelente desempenho hoje turma, a aula de hoje está finalizada"],
    [2, 1, "~ Finalmente a aula está finalizada, estou morto... mas não me lembro de ter visto a Iris hoje, que estranho..."],
    [2, -1, "* Sai da sala preocupado"],
	[1, 2, "Esses alunos estão ficando cada vez melhores em dominar sua energia Rift, a Lisa realmente tinha razão em criar essa Academia"],
	[2, 8, "* Chega de surpresa por trás de Bopi"],
	[2, 8, "Eai lata velha! Qual a boa!"],
	[1, 2, "Li..Li...Lisa??? o que faz por aqui?"],
	[2, 8, "Seu Robô-Bobo eu sou a diretora esqueceu?"],
	[1, 2, "Eu me referia ao seu trabalho como líder da Épsilon, como conseguiu vir aqui com tanta demanda?"],
	[2, 8, "Ah você sabe, eu dei uma fugidinha para ver como anda o trabalho do meu amigo!"],
	[1, 2, "Quanta irresponsabilidade... você só quer se divertir um pouco não é mesmo?"],
	[2, 8, "Ah você me conhece seu monte de circuitos bobalhão! :D"],
];
}

if global.lutas==3{
    global.personagem_2 = 6
    dialogos = [
	
	[1, 2, "Caramba... Finalmente consegui fugir dela! Essa mulher é muito doida! Até para os meus parâmetros..."],
	[2, 1, "* Após correr durante 5 minutos, encontra o Professor Bopi"],
	[1, 2, "Raimundo, o que houve? nunca te vi tão ofegante assim, aconteceu alguma coisa?"],
	[2, 1, "Professor, a Iris foi sequestrada! Por favor chame por ajuda"],
	[1, 2, "Você tem certeza disso? irei chamar as autoridades o mais rápido o possível!"],
	[2, 1, "Eu agradeço professor! Estou indo atrás dos culpados"],
	[1, 2, "Tenha muito cuidado! Mesmo você sendo um dos meus melhores alunos, ainda é apenas uma criança!"],
	[2, -1, ""],
    [1, 2, "... impulsivo como sempre."],
    [1, 2, "* Sente uma perturbação na energia Rift ao redor da Academia"],
    [1, 2, "Essa energia... não pertence a nenhum aluno."],
    [1, 2, "Então vocês decidiram agir finalmente."],
    [1, 2, "* Ativa comunicador oculto em seu pulso enquanto caminha rapidamente"],
    [1, 2, "Aqui é Bopi. Código Ômega."],
    [1, 2, "Confirmado. A Gangue Ruptura está ativa na região."],
    [1, 2, "Uma aluna foi capturada."],
    [1, 2, "... Sim."],
    [1, 2, "Raimundo foi atrás deles sozinho."],
    [1, 2, "Não, ainda não mobilizem tropas."],
    [1, 2, "Se Shade estiver envolvido, isso exige discrição. Eu mesmo vou intervir."],
    [1, 2, "* Desativa o comunicador"],
    [1, 2, "Vorath... você está mesmo tentando atravessar novamente?"],
	[2, 6, "Olha... a... explosão! K-Bum na área meu irmão!"],
	[1, 2, "K-Bum! O que vocês estão fazendo com os meus queridos alunos? você vai me dizer agora mesmo!"],
	[2, 6, "Calma chefia, só estou seguindo ordens! E nesse momento eu preciso te atrasar um pouco!"],
	
	
];
}

if global.lutas==4{foto_1 = 2			foto_2 = 6
    global.personagem_2 = 7
    dialogos = [
	[2, 6, "Seguinte... Seus queridos alunos foram levados pela Gangue Ruptura! Se você não correr... será tarde demais! Vá para aquela direção e rápido"],
	[2, 6, "Até logo Robo-bobo..."],
	[2, -1, ""],
	[1, 2, "Que estranho... quem será que era esse cara?"],
    [1, 2, "* Chega ao covil sentindo duas assinaturas energéticas enfraquecendo"],
    [1, 2, "Raimundo... você já está lutando."],
    [1, 2, "* Destrói parte da entrada com um impacto preciso"],
    [1, 2, "Shade!"],
    [2, 7, "Eu imaginei que você viria pessoalmente."],
    [1, 2, "Eu avisei para não enfrentarem isso sozinhos. Solte meus alunos!"],	
    [2, 3, "Professor Bopi!"],
    [2, 7, "Interessante... a Épsilon enviou seu melhor instrutor."],
    [1, 2, "Solte meus alunos, Shade."],
    [2, 7, "Ainda não é hora do confronto final, mas ainda sim, irei lhe testar e ver do que é capaz!"],
	[1, 2, "Pelos meus alunos eu sou capaz de fazer qualquer coisa!"],
	
	

];
}

if global.lutas==5{foto_1 = 2			foto_2 = 7
    global.personagem_2 = 6
    dialogos = [

    [2, 7, "Diga à Épsilon que Vorath está mais próximo do que imaginam."],
    [1, 2, "Você ainda acredita que Vorath vai salvar este mundo?"],
    [2, 7, "Ele vai purificá-lo."],
    [1, 2, "Ele vai destruí-lo."],
    [2, 6, "* Surge bloqueando a saída"],
    [2, 6, "Vocês acharam mesmo que conseguiriam se livrar de mim sem um estouro de despedida?"],
    [1, 2, "É o homem das explosões!"],
    [2, 6, "K-Bum, ao seu dispor!"],
    [2, 6, "Estou pronto para a minha revanche!"],
    [1, 2, "Então você escolheu o oponente errado! De novo!"],
    [2, 6, "HAHA! Eu adoro confiança antes da explosão!"],
];
}

if global.lutas==6{foto_1 = 2			foto_2 = 6
    global.personagem_2 = 1
    dialogos = [
    [2, 6, "* Fica desmaiado no chão..."],
    [2, 7, "* Abre um portal instável atrás de si"],
    [2, 5, "Chefe, precisamos ir!"],
    [2, 4, "Eles estão interferindo no plano!"],
    [2, 7, "Isso ainda não acabou."],
    [2, -1, "* Shade, Bubble e Frosty atravessam o portal e fogem do lugar"],
    [2, -1, ""],
    [2, 3, "Ele fugiu..."],
    [1, 2, "Não. ele recuou. significa que algo muito pior está se aproximando. talvez ele tenha algum plano além disso!"],
    [2, 1, "Professor... o que foi aquilo tudo?"],
    [1, 3, "Quem é essa Gangue Ruptura de verdade?"],
    [1, 2, "... Está na hora de vocês saberem."],
    [1, 2, "A Gangue Ruptura não é apenas um grupo de criminosos."],
    [1, 2, "Eles são devotos de Vorath."],
    [1, 2, "Shade foi um dos primeiros Rifters do Incidente."],
    [1, 2, "Ele acredita que Vorath é a próxima etapa da evolução humana."],
    [2, 1, "E Vorath...?"],
    [1, 2, "Uma entidade interdimensional."],
    [1, 2, "Quando tentou atravessar há dois anos, algo deu errado e o portal colapsou."],
    [1, 2, "Mas parte da energia dele vazou para o nosso mundo."],
    [1, 2, "Essa energia criou os Rifters."],
    [2, 3, "... então nós somos assim por causa dele?"],
    [1, 2, "Sim."],
    [1, 2, "E é por isso que vocês dois são diferentes."],
    [2, 1, "Diferentes como?"],
    [1, 2, "Vocês não apenas receberam energia."],
    [1, 2, "Vocês se sincronizaram com ela."],
    [1, 2, "Se Vorath atravessar completamente..."],
    [1, 2, "Vocês serão o catalisador final."],
    [2, 1, "..."],
    [2, 3, "Então isso ainda não acabou."],
    [1, 2, "Isso está apenas começando... Vamos, vou levar vocês para a base da Épsilon onde minha chefe deve estar nesse momento, pelo menos é o que eu espero!"],
	
];
global.lutas=-1
}
}

//4 - Frosty
if global.capitulo == 4 {
    global.personagem_1 = 4; 

    if global.lutas == 1 {
        global.personagem_2 = 9
        dialogos = [
            [1, 4, "Onde eu estou? O céu... ele não tem fim. Meus pés não tocam o chão..."],
            [1, 4, "Alguém me ajude! Por que minhas mãos estão ficando transparentes? Por que sinto esse frio mortal?"],
            [2, 9, "PEQUENA ALMA... SEU CORPO DE CARNE ESTÁ SE DISSIPANDO NA LUZ."],
            [1, 4, "Eu não quero morrer! Eu só estava caminhando para casa... Por favor, me tire daqui!"],
            [2, 9, "EU POSSO TE SALVAR DESSE LUGAR... VOCÊ SERÁ O MEU ARAUTO NO GELO."],
            [1, 4, "Dói! Sinto como se milhares de agulhas estivessem costurando minha pele!"],
            [2, 9, "SEGURE-SE NA MINHA ENERGIA E TUDO FICARÁ BEM!"],
            [1, 4, "Eu aceito... qualquer coisa... apenas pare com o vazio! Eu quero sentir que existo de novo!"]
        ];
    }

    if global.lutas == 2 {
        global.personagem_2 = 7
        dialogos = [
            [1, 4, "* Volta para o mundo normal, em meio a uma poça de água gelada, tremendo"],
            [1, 4, "Eu voltei... mas olhe para mim. Eu sou uma coisa diferente, eu sou praticamente feita de gelo..."],
            [2, 7, "O mundo chama isso de mutação. Eu chamo de perfeição, Frosty."],
            [1, 4, "Quem é você? De onde você tirou esse nome? Fique longe, se eu te tocar, posso te congelar para sempre!"],
            [2, 7, "Eu sou Shade. Vorath me falou sobre você. Ele quer te curar."],
            [1, 4, "Ele quer... me ajudar? você tem certeza disso?"],
            [2, 7, "Tenho sim, mas o portal colapsou. Ele está preso entre os mundos. Sem ele aqui, seu corpo será sempre assim"],
            [1, 4, "Não... eu não posso continuar assim! O que eu tenho que fazer?"],
            [2, 7, "Lute comigo. Mostre que sua vontade de viver é maior que seu medo. Se você for forte, você poderá se juntar a Gangue Ruptura ao meu lado até o dia da travessia!"]
        ];
    }

    if global.lutas == 3 {
        global.personagem_2 = 5
        dialogos = [
			[1, -1, "* Algumas semanas se passam desde o Incidente em que Frosty é recrutada para participar da Gangue Ruptura..."],
            [2, 5, "Frosty?! É você mesmo? Eu procurei por toda parte! Onde você esteve nessas ultimas semanas?"],
            [1, 4, "Irmão... eu estive no lugar de onde os portais vêm. Eu não sou mais a mesma."],
            [2, 5, "Isso não importa! Vamos para casa!"],
            [1, 4, "Não existe mais 'casa' para mim, Bubble. O meu corpo... eu perdi ele. Eu preciso de Vorath."],
            [2, 5, "Vorath? é com essa pessoa que você esteve esses ultimos dias?"],
            [1, 4, "Ele é o único que me deu um propósito enquanto todo mundo me tratava como uma estatística de acidente!"],
            [1, 4, "Irmão, se você ainda me ama, venha comigo e entre para a Gangue Ruptura! Me ajude a recuperar o meu corpo!"],
            [2, 5, "Eu não posso deixar você se tornar uma criminosa irmã!"],
            [1, 4, "É o único jeito! Por favor... me ajude!"]
        ];
    }

    if global.lutas == 4 {
        global.personagem_2 = 3
        dialogos = [
            [1, -1, "* Após quase 2 anos do Incidente, a Gangue Ruptura reunida começa o seu plano para trazer Vorath ao nosso mundo"],
            [1, 4, "O plano está em movimento. Bubble, pode começar com a armadilha. Eu sinto a energia pura daquela garota Rifter se aproximando."],
            [2, 5, "Eu odeio isso, Frosty... ela é só uma estudante da Academia Nexus. Ela tem a idade que você tinha quando se transformour em uma Rifter."],
            [1, 4, "Não me lembre disso! Cada segundo que hesitamos, eu me lembro menos como é ser humana!"],
            [2, 3, "Ei! Tem alguém machucado aqui? Eu ouvi um pedido de socorro!"],
            [1, 4, "* Se materializando diante de Iris com um olhar triste"],
		    [1, 4, "Desculpa, querida, mas você caiu na armadilha mais idiota do mundo."],
            [1, 4, "~ Sinto muito, garota. Você é a chave para a minha cura. Faremos isso ser rápido..."],
            [2, 3, "Uma Rifter completa?! Por que você está fazendo isso? A Academia pode te ajudar!"],
            [1, 4, "A Academia só quer nos estudar. Vorath quer nos libertar! Prepare-se!"]
        ];
    }

    if global.lutas == 5 {
        global.personagem_2 = 1
        dialogos = [
		
			[2, 3, "Eu não tenho chances contra eles dois juntos..."],	
			[1, 4, "* Congela parcialmente os movimentos de Iris"],
			[2, 3, "Meu corpo... não está respondendo..."],
			[1, 5, "Relaxe. Nosso líder vai explicar tudo."],
			[2, -1, "* Perde a consciência"],
			[2, -1, ""],
			[1, 4, "Sinto muito garota... mas você é extremamente necessária para mim"],
			[2, 1, "Seu.... você vai me pagar! Devolva a Iris agora mesmo!"],
            [2, 5, "Frosty! Esse garoto... o Raimundo... ele derrotou o K-Bum e quase me pegou! Ele é persistente demais!"],
            [1, 4, "Eu cuido dele, Bubble. Leve a Iris para o Shade. O ritual de canalização precisa começar."],
            [2, 1, "Eu não vou deixar vocês machucarem ela!"],
            [1, 4, "Você tem um fogo nos olhos que eu já tive um dia, garoto. Mas o fogo não sobrevive à nevasca."],
            [2, 1, "Eu vi o que vocês fizeram! Vocês são apenas covardes que atacam por trás!"],
            [1, 4, "Covardia? Não... é sobrevivência. Eu vou te derrotar aqui, e você será o segundo catalisador que Shade tanto deseja."],
            [2, 1, "Eu nunca vou servir a vocês! Vou acabar com os seus planos agora mesmo!"],
            [1, 4, "Palavras corajosas para alguém que está prestes a congelar. Vamos ver quanto tempo seu calor dura!"]
        ];
    }

    if global.lutas == 6 {
        global.personagem_2 = 7; 
        dialogos = [
		
		
			[2, 1, "Por favor... me devolvam... a Iris..."],
			[1, 4, "Sinto muito, ela agora vai estar com o nosso mestre, e logo logo você também estará"],
			[2, 1, "Iris... não fui capaz de te proteger..."],
			[2, 1, "* Desmaia"],
			[2, -1, ""],
			[1, 4, "Agora vou levar você até o meu mestre, isso logo logo estará acabado, e eu finalmente..."],
			[1, -1, "* Minutos após o confronto, Raimundo foi levado para o covil da Gangue Ruptura por Frosty"],
            [1, 4, "Raimundo e Iris estão contidos. As correntes de energia Rift estão sugando o potencial deles."],
            [2, 7, "Excelente, Frosty. Você cumpriu seu papel com perfeição. Sente o ar mudando?"],
            [1, 4, "A atmosfera está ficando igual ao lugar onde eu fiquei presa. Vorath está vindo?"],
            [2, 7, "Sim. Mas a Épsilon deve ter detectou a oscilação. Eles logo devem estar chegando aqui."],
            [1, 4, "Se o Professor Bopi ou a Lisa chegarem antes do ritual terminar... o que vai acontecer?"],
            [2, 7, "Não se preocupe, já absorvemos bastante energia deles, o suficiente para que possamos começar a segunda parte do plano"],
            [1, 4, "Se eu estiver sacrificando essas crianças por nada... eu mesma congelarei o seu coração, Shade."],
            [2, 7, "Uma ameaça muito fria vindo de você Frosty... Vamos logo, o destino dos Rifters será decidido hoje na base da Épsilon!"]
        ];
        global.lutas = -1;
    }
}

//5 - Bubble
if global.capitulo==5{
global.personagem_1=5

if global.lutas==1{
    global.personagem_2 = 7
    dialogos = [

    [2, 7, "Bubble, K-Bum, preciso que tragam dois Rifters poderosos para mim."],
    [2, 7, "Sem eles, nosso plano não será completo."],
    [2, 7, "Vocês sabem o que está em jogo. Não falhem."],
    [1, 6, "Entendido, líder. Mas qual é exatamente o objetivo?"],
    [2, 7, "O objetivo é simples. Capturem Rifters capazes de amplificar energia rift."],
    [2, 7, "Cada batalha deles fortalece o vínculo dimensional. É crucial para Vorath."],
    [1, 5, "E se eles resistirem? E se tentarem fugir?"],
    [2, 7, "Então você terá que se adaptar. Não há espaço para erros!"],
    [1, 5, "Eu não acho que esse plano irá funcionar mestre..."],
    [2, 7, "Você ousa desafiar a minha autoridade? lembre-se do que está em jogo aqui!"],
];
}

if global.lutas==2{ foto_1 = 5			foto_2 = 7
    global.personagem_2 = 6
    dialogos = [

    [2, 7, "Se me desafiar novamente, sua irmã..."],
	[2, -1, "* Desaparece nas sombras..."],
    [1, 5, "Droga... se ao menos eu fosse forte o suficiente!..."],
    [1, 5, "Não... eu não conseguiria, acho melhor obedecer pelo bem dela"],
    [2, 6, "Bubble, acho que chegou a hora de ver quem é realmente mais poderoso."],
    [1, 5, "Hahaha, você quer competir comigo? Muito bem, vamos descobrir."],
	[2, -1, ""],
    [1, -1, "* Eles começam a lutar. O chão treme, objetos voam, e o ar vibra com toda essa energia em volta"],
    [2, 6, "Hmph! Você melhorou desde a última vez!"],
    [1, 5, "Não me subestime. Eu nunca deixo uma disputa no empate."],
];
}

if global.lutas==3{
    global.personagem_2 = 3
    dialogos = [
	
    [1, -1, "* Após um confronto intenso, Bubble consegue dominar K-Bum."],
    [1, 5, "Então, K-Bum... você tem alguma ideia de como capturar um Rifter de forma eficiente?"],
    [2, 6, "Talvez... usar uma distração. Algo que os atraia sem suspeitar de perigo."],
    [1, 5, "Perfeito. Eu já tenho um plano em mente... Frosty será útil."],
    [2, 4, "Bubble, estou pronta para ajudá-lo na armadilha."],
    [2, 6, "Nós precisamos que ela siga nosso chamado sem perceber que é uma cilada."],
    [2, 6, "Bubble, você vai lidar com a distração?"],
    [1, 5, "Sim. Vou fingir que há uma criança em perigo. Ela não resistirá a ajudar."],
	[2, 6, "Então, mãos a obra!"],
	[2, -1, ""],
	[1, -1, "* Todos se retiram do covil e começam a armar a armadilha na rua esperando que alguém apareça"],
	[2, 3, "* Iris percebe o chamado de socorro na rua, corre imediatamente para ajudar."],
    [1, 5, "SOCORRO! ALGUÉM AJUDA! UMA CRIANÇA ESTÁ EM PERIGO!"],
    [2, 3, "O quê?! Onde?!"],
    [1, 5, "Ali na esquina! Ela caiu e não consegue se levantar!"],
    [2, 3, "Calma! Eu já estou indo!"],
    [2, 3, "* Corre sem pensar duas vezes"],
    [2, 3, "Ei! Está tudo bem-"],
    [1, -1, "* A criança começa a se desfazer em água"],
    [2, 3, "... isso é..."],
    [1, 4, "* Se materializa atrás dela"],
    [1, 4, "Desculpa, querida."],
    [1, 4, "Mas você caiu na armadilha mais idiota do mundo."],
    [1, 5, "~ Caramba, essa distração idiota realmente funcionou? hora de fazer o trabalho sujo!"],
	
];
}

if global.lutas==4{
    global.personagem_2 = 4
    dialogos = [

	[1, -1, "* Minutos após o confronto... Bubble e Frosty conseguem derrotar Iris e sequestrar ela"],
    [1, 5, "* Bubble caminha ao lado de Frosty carregando Iris desacordada"],
    [1, 5, "Então... você realmente acredita nesse plano? Por que seguimos essas ordens?"],
    [2, 4, "Bubble, não é que eu acredite nisso mas... isso é necessário. Algo maior está em jogo."],
    [1, 5, "Eu sei, Frosty... mas nunca me acostumo com isso."],
    [2, 4, "Não temos escolha. Se não fizermos, outros sofrerão as consequências, e nunca mais poderei voltar ao normal..."],
    [1, -1, ""],
    [2, -1, "* Eles continuam pelo caminho, conversando sobre a gangue, os riscos e a necessidade de manter Vorath em movimento"],
    [2, 4, "O líder espera resultados... e não tolera falhas."],
    [2, 4, "Então cumprimos as ordens, com o objetivo de conseguirmos recuperar o meu corpo novamente"],
    [1, 5, "Sim... Vorath está com sua humanidade no outro mundo, e se conseguirmos ajudar ele a vir para o nosso, ele prometeu devolver o seu corpo a forma normal!"],
    [1, 5, "Mas irmã, ainda acho que isso seja errado!"],
    [2, 4, "Errado ou não, é a única forma de recuperarmos o meu corpo! Você não sabe o que eu passo todo o dia!"],
	
];
}

if global.lutas==5{ foto_1 = 5			foto_2 = 4
    global.personagem_2 = 1
    dialogos = [
    [2, 4, "Você não sabe como é para mim ser uma Rifter completa... as pessoas me olham, com olhar de desprezo em qualquer lugar... eu quero me libertar disso tudo!"],
	[2, 4, "Por ser apenas metade Rifter, você não tem essas mudanças grotescas no seu corpo como eu... você ainda possui sua humanidade..."],
	
    [1, 5, "* Bubble percebe Raimundo se aproximando de forma determinada"],
    [1, 5, "Então é você... pensa que pode nos parar?"],
    [2, 1, "Eu vou acabar com você!"],
    [1, 5, "Vamos ver se sua determinação é suficiente!"],
];
}

if global.lutas==6{
    global.personagem_2 = 7
    dialogos = [

	[1, 5, "Caramba, ele é muito forte mesmo, meus golpes quase não fizeram efeito nele, é mais difícil capturar ele do que essa mulher aqui"],
	[2, 1, "Você não tem mais escapatória! Devolva a Iris e se renda agora, seu Rifter traiçoeiro!"],
	[1, 5, "Frosty, agora é com você!"],
	[1, 4, "Tudo bem irmão, vou acabar com ele agora mesmo! Para realizar nosso objetivo farei qualquer coisa! Mesmo com peso em meu coração..."],
	[2, -1, ""],
	[1, -1, "* A luta se inicia, Raimundo é um adversário formidável, mas não consegue vencer Frosty, uma Rifter completa pois estava cansado com sua luta contra Bubble"],
	[1, -1, "* Raimundo então é desmaiado e levado por Frosty e Bubble, junto de Iris que foi sequestrada anteriormente"],
    [1, 5, "* Bubble chega ao covil, exausto, carregando Iris"],
    [1, 5, "Ela foi capturada conforme as instruções do líder."],
    [2, 7, "Muito bem Bubble, fez um ótimo trabalho! Você também Frosty, nosso líder Vorath vai ficar muito feliz em saber dos seus progressos!"],
    [1, 5, "* Bubble respira fundo, olhando para Frosty e Iris, sentindo o peso de suas escolhas"],
    [2, 7, "Nossa missão ainda não acabou. Prepare-se para o próximo passo."],
    [1, 5, "* Bubble concorda silenciosamente, resignado, sabendo que há algo maior por trás de tudo."]
];

global.lutas=-1
}

}

//6 - K-Bum
if global.capitulo == 6 {
    global.personagem_1 = 6; 

    if global.lutas == 1 {
        global.personagem_2 = 5;
        dialogos = [
            [1, 6, "Bubble... você realmente acha que essas suas bolinhas de sabão podem segurar um Rifter de verdade?"],
            [2, 5, "Hahaha, K-Bum, meu poder é mais complexo do que você imagina. Está pronto para ser derrotado?"],
            [1, 6, "Você fala demais. Vamos ver se consegue me acompanhar quando as coisas começarem a explodir!"],
            [2, 5, "Ótimo! Quem vencer essa rodada decide o plano para capturar o alvo da Academia Nexus."],
            [1, 6, "Prepare-se, Bubble! Eu não vou facilitar só porque somos do mesmo lado!"],
            [2, 5, "Digo o mesmo. Que vença o mais forte!"],
        ];
    }

    if global.lutas == 2 {
        global.personagem_2 = 1
        dialogos = [
			[1, 6, "* K-bum anda até a Academia Nexus para procurar por Raimundo."],
			[1, 6, "Bom, não tinha o que fazer... acho que a melhor estratégia era deixar ele me vencer mesmo, pelo menos agora estou um pouco livre para investigar..."],
            [1, 6, "* K-Bum observa em volta da Academia Nexus admirado com o lugar"],
			[2, 1, "* Vai para fora da Academia Nexus e acaba esbarrando em K-Bum"],
			[1, 6, "Ei! Olha pra onde anda, não queremos causar uma explosão atoa!"],
            [1, 6, "~ Então você é o prodígio do Bopi? Parece bem vulnerável para mim."],
            [2, 1, "Quem é você? você não parece estudar aqui, mas sinto uma energia estranha, você é um Rifter?"],
            [1, 6, "Pode me chamar de K-Bum. E eu vim aqui para ver se você realmente vale todo o esforço da Gangue Ruptura."],
            [1, 6, "Tente me expulsar, garoto! Vamos ver se sua energia é tão explosiva quanto a minha!"],
        ];
    }
	
    if global.lutas == 3 {
        global.personagem_2 = 8; 
        dialogos = [
            [1, 6, "Você é persistente, admito. Mas ainda falta técnica."],
			[2, 1, "Agora me diga, quem é você e o que está fazendo aqui! O que é a Gangue Ruptura?"],
			[1, 6, "Estou apenas seguindo ordens meu caro, nada pessoal! Bubble me pediu para vir aqui encontrar e levar algum Rifter poderoso para ele, e acho que acabei de encontrar!"],
			[2, 1, "Bubble? quem é esse? outro membro da Gangue Ruptura? espera, levar? foram vocês que pegaram a Iris?"],
            [1, 6, "A garota? Ela está indo para o covil da Ruptura... mas um fracote como você não duraria dois minutos lá sozinho."],
            [2, 1, "Eu vou salvar ela, não importa o que você diga! Eu vou passar por cima de qualquer um que estiver no meu caminho!"],
			[1, 6, "Calma calma amigo, não precisa detonar comigo, deixa eu lhe dar uma pequena dica, ele correu para aquela direção ali com ela! E logo ele vai..."],
			[2, 1, "* Corre na direção apontada sem pensar duas vezes sem nem continuar ouvindo o resto do que foi dito"],
			[2, -1, ""],
			[1, 6, "Esse garoto é realmente um estouro! Espero que ele consiga recuperar sua amiga... mas vamos ao que interessa agora..."],
            [1, 6, "* K-Bum se encontra com Lisa em um local isolado antes de voltar ao covil."],
            [2, 8, "Agente K-Bum. Qual o status do sequestro?"],
            [1, 6, "A garota está no covil. Shade está usando ela para atrair o Raimundo e alimentar o Vorath."],
            [2, 8, "Isso é perigoso demais. O Bopi já está em movimento?"],
            [1, 6, "Sim, eu dei o empurrão necessário. Mas preciso que você teste minha prontidão... se eu falhar contra o Shade, o disfarce não servirá de nada."],
            [2, 8, "Entendo. Você quer um treino real antes da missão final."],
            [1, 6, "Exato, Chefe! Não pegue leve, preciso estar no topo para garantir que eles saiam vivos de lá!"],
            [2, 8, "Muito bem. Mostre-me o que aprendeu infiltrado na Ruptura, meu querido Kael!"],
        ];
    }

    if global.lutas == 4 { foto_1 = 6			foto_2 = 8        global.personagem_2 = 2
        dialogos = [

            [2, 8, "Parabéns Kael, você está em ótima forma! Eu te ensinei direitinho!"],
            [1, 6, "Ah para com isso mãe, assim você me deixa com vergonha... me chama de K-Bum!"],
			[2, 8, "Tudo bem, K-Bum, preciso que você vá atrás dos garotos agora! Encontre Bopi e auxilie ele caso achar necessário! Tome cuidado para não revelar o seu disfarce aos inimigos"],
			[1, 6, "Tudo bem lider!"],
			[2, 8, "Eu vou voltar para a base agora, preciso verificar se está tudo certo por lá! Eu tenho uma leve ideia do que eles podem estar querendo com tudo isso!"], 
			[2, -1, "* Lisa vai embora rapidamente do local!"],
			[2, -1, ""],
			[1, 6, "Minha hora de brilhar chegou, vou explodir a casa toda!"],
			[1, 6, "* Corre em direção ao covil, chegando lá minutos depois"],
		    [1, 6, "* Surge bloqueando a saída"],
		    [1, 6, "Vocês acharam mesmo que conseguiriam se livrar de mim sem um estouro de despedida?"],
            [2, 2, "K-Bum! Pare agora mesmo! Não deixarei você ferir mais nenhum dos meus alunos!"],
            [1, 6, "Psil! Abaixe a guarda, Professor! Olha o que eu tenho aqui..."],
            [1, 6, "* K-Bum mostra rapidamente o comunicador da Épsilon escondido sob a luva."],
            [2, 2, "O quê? Você... trabalha para a Lisa?"],
            [1, 6, "Shhh! Não grite! Eu sou o espião dela. Mas para o Shade não suspeitar, temos que fazer parecer uma luta real!"],
            [2, 2, "Entendi... você quer que eu te enfrente para manter seu disfarce escondido deles?"],
            [1, 6, "Isso! Me ataque com tudo, Bopi! Depois eu garanto que vou lhe explicar toda a situação!"],
            [2, 2, "Se é pelo bem dos alunos... prepare-se!"],
			[1, 6, "Estou pronto para a minha revanche!"],
			[2, 2, "Então você escolheu o oponente errado! De novo!"],
			[1, 6, "HAHA! Eu adoro confiança antes da explosão!"],
        ];
    }

    if global.lutas == 5{
        global.personagem_2 = 1
        dialogos = [
			[1, 6, "* Fica fingindo desmaio no chão..."],
			[1, -1, ""],
			[2, 7, "* Abre um portal instável atrás de si"],
			[2, 5, "Chefe, precisamos ir!"],
			[2, 4, "Eles estão interferindo no plano!"],
			[2, 7, "Isso ainda não acabou."],
		    [2, -1, "Shade, Bubble e Frosty atravessam o portal e fogem do lugar"],
		    [2, -1, ""],
			[1, 3, "Ele fugiu..."],
			[1, 6, "* Depois de alguns minutos se lavanta do chão..."],
			[1, 6, "Ufa, essa foi por pouco, você quase estragou meu disfarce lata velha!"],
			[2, 2, "Lata velha? apenas a Lisa me chama assim! Então... você é filho dela?"],
			[1, 6, "Isso mesmo Bopi! Eu me chamo Kael Burns, codinome K-Bum! é um prazer te conhecer oficialmente lata velha!"],
            [1, 6, "Mas antes de conversarmos, vamos rápido, o covil está instável! Venha por aqui antes de tudo desmoronar!"],
            [2, 1, "K-Bum? Você está nos ajudando de verdade?"],
            [2, 2, "Ele está conosco, Raimundo. Explicações depois, agora corram!"],
            [1, -1, ""],
			[2, -1, ""],
			[1, -1, "* O covil desaba, deixando apenas escombros do que um dia já foi um covil..."],
            [1, 6, "Não acredito que Shade planejava me deixar pra trás e morrer... bom, ele devia ter suas suspeitas sobre mim... acho que meu disfarce não duraria muito tempo."],
            [1, 6, "Bopi, me diga, você consegue se comunicar com a Lisa nesse momento? estou com uma sensação muito ruim!"],
			[2, 2, "Por algum motivo eles não respondem, acho que algo pode ter acontecido!"],
			[1, 1, "Algo ter acontecido? o que você quer dizer com isso?"],
			[2, 3, "Será que não é mais um plano da Gangue Ruptura? acho melhor corrermos!"],
			[1, 6, "Vocês tem razão! é melhor irmos o mais rápido possível de volta a base da Épsilon! Agora mesmo!"],
			[2, 1, "Esperem um pouco... Mesmo você fazendo parte da Épsilon, eu não posso perdoar você por ter ajudado a raptar a Iris dessa forma!"],
			[1, 6, "O que? garoto... você quer tratar sobre isso agora mesmo? tem certeza?"],
			[2, 1, "Se não resolvermos isso agora mesmo, não conseguirei confiar em você! Você precisa pagar por esse plano idiota!"],
			[1, 6, "~ Mas que garoto impulsivo... Depois eu que sou o explosivo!"],
        ];
    }

	if global.lutas == 6 {
    global.personagem_2 = 8;
    dialogos = [
        [1, -1, "* K-Bum, Raimundo, Iris e Bopi chegam às coordenadas da Base de Operações da Épsilon."],
        [1, 1, "Não... não pode ser..."],
        [1, 6, "Mas que detonação foi essa?! A base está em ruínas... nada deveria ter passado pelas defesas!"],
        [2, 2, "Lisa! Onde ela está?! Lisa, responda!"],
        [1, -1, "* Entre os destroços e faíscas elétricas, Lisa surge caminhando lentamente. Seus olhos emitem uma luz arroxeada instável."],
        [1, 6, "Chefe? Lisa! Você está bem? O que aconteceu aqui?"],
        [2, 8, "... O receptáculo... é imperfeito... mas a vontade de Vorath... é absoluta..."],
        [2, 2, "Esses olhos... Ela está sendo controlada por energia Rift pura! Lisa, lute contra isso!"],
        [1, 6, "Lisa, acorde! Sou eu, K-Bum! Não me diga que o Shade conseguiu te pegar?!"],
        [2, 8, "* Lisa levanta a mão, e uma onda de energia escura joga os destroços para longe."],
        [2, 8, "A Épsilon... foi uma distração. O despertar... começou."],
        [1, 6, "Droga! Ela não está ouvindo! Se não pararmos ela agora, ela vai destruir o que sobrou da gente!"],
        [2, 1, "K-Bum, não podemos machucar ela!"],
        [1, 6, "Eu não vou machucar... vou dar um choque de realidade! Recuem, eu cuido disso!"],
        [2, 8, "Sua existência... será consumida!"],
        [1, 6, "Pode vir, Chefe! Vamos ver se você ainda lembra como se luta contra o seu melhor agente!"],
    ];
}

	if global.lutas == 7 {
    global.personagem_2 = 8;
    dialogos = [
        [1, -1, "* Lisa cai de joelhos, a energia roxa desaparecendo lentamente de seus olhos."],
        [1, 6, "Lisa! Você voltou? Fala comigo!"],
        [2, 8, "* Tossindo * K-Bum... vocês... precisam sair daqui..."],
        [1, 2, "O que aconteceu, Lisa? Quem fez isso?"],
        [2, 8, "Vorath... ele não quer apenas os portais... ele quer o controle mental de todos os Rifters..."],
        [1, 6, "Nós vamos tirar você daqui. A missão ainda não acabou."],
        [2, 8, "Não... olhem para o céu..."],
        [1, -1, "* Um imenso portal se abre sobre os restos da base, sinalizando que o fim está próximo!"],
        [1, 6, "Agora sim... a coisa ficou explosiva de verdade."],
    ];
    global.lutas = -1;
}

}

//7 - SHADE
if global.capitulo == 7 {
    global.personagem_1 = 7

    if global.lutas == 1 {
        global.personagem_2 = 7; 
        dialogos = [

            [1, -1, "* 2 anos atrás, antes do Incidente Intermundos acontecer..."],
            [1, -1, "* Shade está em um momento de desespero profundo."],
            [1, 7, "Não aguento mais... esse peso no peito, essa angústia que não passa."],
            [1, 7, "Por que isso teve que acontecer?... Meus pais, assassinados sem motivo... por um mundo tão cruel!"],
            [1, 7, "Se houvesse um pingo de bondade neste universo, ele simplesmente pararia tudo isso."],
            [2, -1, "* O céu se dissolve em uma luz branca, quente e reconfortante."],
            [2, -1, "PEQUENA ALMA... POR QUE VOCÊ CHORA? SUA DOR ECOA ATÉ ONDE O SOFRIMENTO NÃO EXISTE."],
            [1, 7, "Que voz é essa? Sinto uma paz... mas meu corpo está mudando! O que está acontecendo?!"],
            [2, -1, "MEU NOME É VORATH, EU SOU UM ANJO, EU TENTEI TE ALCANÇAR PARA ENXUGAR SUAS LÁGRIMAS, MAS MEU MUNDO É LUZ DEMAIS PARA O SEU..."],
			[2,-1,""],
            [1, -1, "* A realidade ao redor de Shade começa a distorcer, alguma coisa parece estar fora do lugar, mas não se sabe o que"],
            [1, -1, "* Uma energia estranha começa a ecoar em diversos lugares no mundo, portais estranhos se abrem com uma energia misteriosa"],
            [1, -1, "* Em diversos lugares é possível ouvir gritos de pesssoas, uma confusão generalizada em diferentes pontos do planeta"],
            [1, -1, "* A catastrofe que futuramente será chamada Incidente Intermundos começou..."],
            [2, -1, "MEU TOQUE CAUSOU UMA RUPTURA. NÃO ERA ISSO QUE EU PLANEJAVA CAUSAR NO SEU MUNDO, MAS ISSO TAMBÉM ESTÁ INFLUENCIANDO O MEU"],
            [1, 7, "Algo está saindo de mim... é toda a minha tristeza se materializando! Ela quer me puxar de volta!"],
            [2, -1, "EXPULSE A ESCURIDÃO QUE TE CONSOME. LUTE CONTRA SUA PRÓPRIA DOR PARA QUE POSSAMOS TRAZER A PAZ A TODOS."],
            [1, 7, "Se você é a resposta para a minha dor... eu lutarei!"]
        ];
    }

    if global.lutas == 2 {
        global.personagem_2 = 4
        dialogos = [
            [1, 7, "* Shade agora é o primeiro Rifter, cercado pelos portais recém-abertos."],
            [1, 7, "O mundo mudou... há caos em todo lugar. Precisamos purificar esse mundo!"],
            [2, -1, "A BARREIRA QUE SEPARA A PAZ DA DOR FOI DANIFICADA. MAS AINDA NÃO POSSO PASSAR PARA O SEU MUNDO"],
            [2, -1, "QUANDO EU ATRAVESSAR COMPLETAMENTE, NÃO HAVERÁ MAIS NECESSIDADE DE CHORAR. TODOS SERÃO LUZ."],
            [1, 7, "Eles estão assustados, mas eles não entendem, você é a resposta as nossas orações! Você vai trazer a paz que esse mundo tanto precisa!"],
            [2, -1, "ELES NÃO ENTENDEM A PRÓPRIA CURA. AJUDE-OS A VER, MEU PROFETA. REÚNA OS QUE SOFREM."],
            [1, 7, "Eu entendo agora. A humanidade está doente e você é a cura. Eu vou preparar o caminho para o seu abraço final."],
			[2, -1, "VÁ EM BUSCA DAQUELA QUE EU ACABEI DE LIBERTAR, CUJO NOME SERÁ FROSTY"],
			[1, -1, "* Shade anda alguns minutos até que encontre onde Frosty estava"],
            [2, 4, "Eu voltei... mas olhe para mim. Eu sou uma coisa diferente, eu sou praticamente feita de gelo..."],
            [1, 7, "O mundo chama isso de mutação. Eu chamo de perfeição, Frosty."],
            [2, 4, "Quem é você? De onde você tirou esse nome? Fique longe, se eu te tocar, posso te congelar para sempre!"],
            [1, 7, "Eu sou Shade. Vorath me falou sobre você. Ele quer te curar."],
			[2, 4, "Sou um monstro que ninguém consegue tocar sem congelar!"],
			[1, 7, "Você não é um monstro. Você é um reflexo da dor do mundo. Mas o anjo Vorath ouviu seu lamento."],
			[2, 4, "Um anjo? Nesse mundo quebrado?"],
			[2, 4, "Se ele pode tirar essa angústia de mim... eu farei qualquer coisa por isso!"],
            [1, 7, "Ótimo. Deixe que sua energia flua. Vamos expurgar o mal desse mundo! Me mostre do que você é capaz!"]
		];
			
    }

    if global.lutas == 3 {
        global.personagem_2 = 6
        dialogos = [
			[1, -1, "* Algumas semanas se passam desde que Shade recrutou Frosty para sua gangue"],
			[1, -1, "* Shade pediu para que Frosty recrutasse mais alguém para aumentarem suas forças, e começou a fazer o mesmo"],
			[1, -1, "* Até que certo dia se deparou com K-Bum, um indivíduo Rift conhecido por causar explosões!"],
            [1, 7, "K-Bum. Você usa explosões para preencher o silêncio da sua alma, não é?"],
            [2, 6, "Eu só gosto de barulho. O mundo é chato demais sem uns estouros."],
            [1, 7, "O barulho é apenas um grito por mudança. Junte-se a mim e a Vorath! Você verá a maior transformação que este planeta já viu."],
            [2, 6, "~ Esse cara... me parece um fanático muito perigoso! é melhor eu ficar de olho nele!"],
            [2, 6, "Se esse Vorath consegue fazer um estrago maior que o meu, então estou dentro. Mas mostre que você tem fogo nas veias primeiro!"],
            [1, 7, "Vou te mostrar todo o poder que um seguidor de Vorath possui!"]
        ];
    }

    if global.lutas == 4 {
        global.personagem_2 = 8
        dialogos = [
		
			[1, -1, "* Após quase 2 anos de planejamento e organização, Shade começou seu plano para trazer Vorath ao nosso mundo, sabendo que esse impacto causaria a destruição do nosso mundo."],
			[1, -1, "* Após a Gangue Ruptura sequestrar 2 dos Rifters mais poderosos da Academia Nexus, o professor Bopi foi ao resgate e conseguiu recuperar os seus alunos!"],		
			[1, 7, "* Abre um portal instável atrás de si"],
			[2, 5, "Chefe, precisamos ir!"],
			[2, 4, "Eles estão interferindo no plano!"],
			[1, 7, "Isso ainda não acabou."],
			[1, 7, "Agora que absorvemos boa parte da energia desses dois Rifters, podemos começar nosso segundo plano! Invadir a base da Épsilon!"],
			[2, 4, "Vamos! Podemos ir agora mesmo!"],
			[2, -1, ""],
			[1, -1, "* Shade, Bubble e Frosty atravessam o portal e fogem do lugar"],	
            [1, -1, "* Minutos após ter entrado no portal, Shade aparece na base da Épsilon e invade o lugar com uma serenidade assustadora."],
            [1, 7, "Lisa. Pare de lutar. Você está cansada de carregar o peso de proteger a todos."],
            [2, 8, "Shade! Você enlouqueceu? Seus portais estão rasgando a realidade!"],
            [1, 7, "Não, Lisa. Eles estão costurando a realidade com a perfeição. O portal que vocês construíram... ele é o convite que Vorath esperava."],
            [2, 8, "Nós nunca deixaremos uma entidade de outro mundo invadir o nosso!"],
            [1, 7, "Não é uma invasão. É um resgate. Vou livrar você dessa carga, Lisa. Deixe que o anjo tome o controle."],
            [2, 8, "Anjo? do que você está falando? Eu vou lutar até o fim para impedir esse delírio!"],
            [1, 7, "Sua resistência é apenas medo da cura. Eu vou te mostrar a paz, mesmo que tenha que forçá-la!"]
        ];
    }

    if global.lutas == 5 {
        global.personagem_2 = 8
        dialogos = [
            [1, 7, "Silêncio agora, Lisa. Sinta o calor de Vorath através de mim. Não há mais decisões, não há mais medo."],
            [2, 8, "É... tão... brilhante..."],
            [1, 7, "Agora, use suas máquinas para amplificar o nosso poder. Mostre ao nosso anjo o caminho de casa."],
            [2, 8, "Iniciando... sequência de... abertura... de portal..."],
            [1, 7, "Raimundo, Iris, Bopi... cheguem a tempo de ver o sol nascer pela última vez. O sofrimento acaba hoje!"]
        ];
        global.lutas = -1;
    }
}

//8 - LISA
if global.capitulo == 8 {
    global.personagem_1 = 8

    if global.lutas == 1 {
        global.personagem_2 = 2
        dialogos = [
            [1, 8, "Bopi, o mundo está mudando rápido demais. Não podemos apenas caçar Rifters, precisamos ensiná-los."],
            [2, 2, "Você quer criar uma escola em meio ao caos, Lisa? Isso é... audacioso, até para você."],
            [1, 8, "A Academia Nexus será o futuro. Mas preciso de um instrutor que não seja apenas metal e código, preciso de alguém com alma."],
            [2, 2, "Meus circuitos são dedicados à lógica, mas minha lealdade é sua. Você tem certeza que eu sou o melhor para isso?"],
            [1, 8, "Só há um jeito de saber. Se você conseguir ler meus movimentos e se adaptar, saberá ensinar os jovens Rifters!"],
            [2, 2, "Entendido. Iniciando protocolo de avaliação de combate!"],
            [1, 8, "Não pegue leve, lata velha! Meus alunos não terão essa sorte lá fora!"]
        ];
    }

    if global.lutas == 2 {foto_1 = 8			foto_2 = 2
        global.personagem_2 = 6
        dialogos = [
			[1, 8, "Viu! Eu sabia que você tinha capacidades para isso lata velha! Você vai ser um ótimo professor!"],
			[2, 2, "Se você está dizendo... vou me esforçar ao máximo para cumprir o seu desejo!"],
			[1, 8, "Essa é a ideia Bopi! Estou apostando minhas fichas em você!"],
			[2, -1, "* Bopi se retira para começar a pensar em como poderia ser um bom professor de Rifters, já que algo do tipo ainda não existe no mundo... seu sistema precisa se adaptar a isso..."],
			[2, -1,""],
			[1, 8, "* Lisa começa a andar um pouco pela base da Épsilon feliz por poder começar a executar sua ideia da academia"],
			[2, 6, "* Derrepente K-Bum aparece"],
            [1, 8, "Filho, você viu os relatórios? Essa tal 'Gangue Ruptura' não é formada por batedores de carteira comuns."],
            [2, 6, "Eu vi, mãe. Eles estão recrutando Rifters instáveis. Se continuarem assim, vão causar um novo Incidente."],
            [1, 8, "Eu preciso de alguém lá dentro. Alguém que saiba se virar em uma explosão e que eles não desconfiem."],
            [2, 6, "Você quer que eu me infiltre? Sabe que se eu for pego, não tem volta, né?"],
            [1, 8, "Eu sei... e isso me apavora. Mas você é o único em quem confio para uma missão difícil como esta."],
            [2, 6, "Tudo bem. Mas antes de eu ir para aquele buraco de vilões, vamos ver se você ainda consegue acompanhar seu filho!"],
            [1, 8, "K-Bum... tome cuidado. Eu não me perdoaria se te perdesse... Agora, mostre-me seu fogo!"]
        ];
    }

    if global.lutas == 3 {
        global.personagem_2 = 5;
        dialogos = [
			[1, -1,"* Voltando aos tempos atuais... logo após a fuga de Shade, Frosty e Bubble do covil da Ruptura..."],
            [1, -1, "* Um portal surge no centro do comando. Shade, Frosty e Bubble atravessam."],
            [1, 8, "Shade! Como você atravessou nossas defesas?!"],
            [2, 5, "Digamos que encontramos um meio para nos teletransportar para dentro disso tudo!"],
            [1, 8, "Bubble... você era um garoto brilhante. Por que se juntar a esse lunático?"],
            [2, 5, "O 'lunático' é o único que prometeu salvar minha irmã! Saia do caminho, Lisa!"],
            [1, 8, "Eu não posso permitir que vocês usem esse portal artificial. Se contenha, garoto!"]
        ];
    }

    if global.lutas == 4 {
        global.personagem_2 = 4
        dialogos = [
            [2, 4, "Pare, Lisa. Eu não quero te machucar, mas eu preciso que aquele portal funcione!"],
            [1, 8, "Frosty... olhe para você. Vorath não está te curando, ele está te consumindo como combustível!"],
            [2, 4, "Você mente! Ele é a luz! Ele prometeu devolver minha vida!"],
            [1, 8, "Eu sinto muito, querida. Mas como líder desta base, devo proteger esse lugar a todo custo!"],
            [2, 4, "Cale a boca! Eu vou ter meu corpo de volta, nem que eu precise congelar esta base inteira!"]
        ];
    }

    if global.lutas == 5 {
        global.personagem_2 = 7
        dialogos = [
            [2, 7, "Seus peões caíram, Lisa. Agora é só você e o inevitável."],
            [1, 8, "Shade, você causou o sofrimento de tanta gente. O que você acha que Vorath vai fazer com você quando não for mais útil?"],
            [2, 7, "Eu serei parte da luz. Algo que uma burocrata como você nunca entenderia."],
            [1, 8, "Eu entendo de proteção. E eu vou proteger este mundo de você até meu último suspiro!"],
            [2, 7, "Seu mundo já acabou. Você só esqueceu de cair. Vamos apressar isso!"]
        ];
    }

    if global.lutas == 6 {
        global.personagem_2 = 9
        dialogos = [
            [1, -1, "* Lisa está exausta. Uma presença colossal começa a se manifestar através do portal da base."],
            [2, 9, "LISA... SUA VONTADE É ADMIRÁVEL. MAS SUA RESISTÊNCIA SÓ PROLONGA A AGONIA."],
            [1, 8, "Que... que pressão é essa? Meus ossos... parecem que vão quebrar..."],
            [2, 9, "EU NÃO QUERO SUA DOR. EU APENAS QUERO PAZ. COM O SEU CONHECIMENTO, O PORTAL SERÁ PERFEITO."],
            [1, 8, "Nunca! Eu prefiro morrer do que ser sua marionete!"],
            [2, 9, "ENTRE NA MINHA LUZ, LISA. E VEJA O MUNDO ATRAVÉS DOS MEUS OLHOS!"],
            [1, 8, "N-NÃO! K-BUM... ME AJU..."],
            [1, 8, "* A luz consome Lisa, e seu olhar torna-se um vazio púrpura."],
			[1, 8, "É... tão... brilhante..."],
			[1, 8, "Não consigo....Resistir..."],
            [2, 7, "Agora, use suas máquinas para amplificar o nosso poder. Mostre ao nosso anjo o caminho de casa."],
            [1, 8, "Iniciando... sequência de... abertura... de portal..."],
			
        ];
		
		global.lutas = -1;
    }
    
}

//9 - VORATH
if global.capitulo == 9 {
    global.personagem_1 = 9; 


    if global.lutas == 1 {
        global.personagem_2 = 7; 
        dialogos = [
            [1, 9, "* Do vasto oceano de luz pura, Vorath observa o plano denso da Terra."],
            [1, 9, "Que lugar é este... onde as cores são foscas e o ar pesa com o lamento de bilhões?"],
            [1, 9, "Ali... uma alma brilha com uma dor profunda. Shade. Por que você deseja o fim?"],
            [2, 7, "* Shade em seu beco, sem ver Vorath * Não há saída... o mundo é apenas silêncio e solidão..."],
            [1, 9, "Não chore, pequena luz. Eu atravessarei o abismo. Eu te darei a paz que meu mundo respira!"],
            [1, -1, "* Vorath tenta tocar a alma de Shade, mas a diferença de dimensões cria uma explosão de energia."],
            [1, 9, "O choque... é forte demais! Suas sombras estão resistindo à minha luz! Deixe-me purificar você!"],
            [2, 7, "O que é isso?! Minha mente... está pegando fogo! Afaste-se!"],
            [1, 9, "Não tema! Eu vou arrancar essa escuridão de você, nem que eu precise quebrar as leis do seu universo!"]
        ];
    }

    if global.lutas == 2 {
        global.personagem_2 = 4
        dialogos = [
            [1, -1, "* O Incidente Intermundos ocorreu. Vorath está preso entre as dimensões."],
            [1, 9, "Shade, meu profeta... o caminho foi aberto, mas a travessia é instável."],
            [2, 7, "O mundo está mudando, Vorath. Eles estão ganhando poderes... ou maldições."],
            [1, 9, "Espere... uma criança atravessou o véu! Ela está sendo consumida pela luz pura!"],
            [2, 4, "* Frosty gritando * Onde eu estou?! Está tudo brilhando... dói! Está congelando!"],
            [1, 9, "Sua forma física não aguenta meu mundo! Shade, ajude-me a enviá-la de volta antes que ela se dissolva!"],
            [1, 9, "Eu vou moldar a energia ao redor dela para protegê-la, mas o tempo aqui corre diferente..."],
            [2, 4, "SOCORRO!"],
            [1, 9, "Resista, pequena! Eu vou te devolver ao seu irmão, mas você nunca mais será a mesma..."]
        ];
    }

    if global.lutas == 3 {
        global.personagem_2 = 9 
        dialogos = [
            [1, 9, "* Semanas se passaram. Vorath começa a tremer, sua luz está se tornando acinzentada."],
            [1, 9, "O que é isso... esses pensamentos... ódio... ganância... inveja..."],
            [1, 9, "A energia que flui dos portais... ela traz o veneno da alma humana! Está me infectando!"],
            [2, 9, "* Uma voz distorcida de si mesmo * Por que salvá-los? Eles são podres. Destrua-os e governe o vazio!"],
            [1, 9, "Não! Eu sou a luz! Eu vim para ajudar!"],
            [2, 9, "Você sentiu a dor do Shade... agora sinta a malícia de toda a humanidade! Aceite a corrupção!"],
            [1, 9, "Saia da minha mente! Eu preciso manter minha pureza... ou o mundo será condenado!"]
        ];
    }

    if global.lutas == 4 {
        global.personagem_2 = 8; 
        dialogos = [
            [1, 9, "* Vorath agora tem uma aura instável e agressiva."],
            [1, 9, "Shade... eu não consigo... me segurar por muito tempo. A maldade deste mundo é um oceano de lama."],
            [2, 7, "Mestre, você está diferente. Sua luz... ela queima agora."],
            [1, 9, "Eu preciso de âncoras! Traga-me os Rifters mais poderosos que encontrar neste mundo..."],
            [1, 9, "A energia pura deles servirá como purificadores..."],
            [2, 7, "Faremos como deseja. A Ruptura está pronta."],
			[2,-1,""],
			[1,-1,"* Voltando para os tempos atuais... durante o ataque de Shade, Frosty e Bubble a base da Épsilon"],
            [2, 8, "Shade! Pare! Você não sabe o que está trazendo para o nosso mundo!"],
            [1, 9, "* A voz de Vorath ecoa por toda a base, fazendo as paredes tremerem"],
            [1, 9, "NÓS TRAZEMOS O FIM DE TODA DOR, MULHER HUMANA! SINTA O PESO DE TODA MINHA COMPAIXÃO!"],
            [2, 8, "Essa voz... é a própria fonte do Incidente?!"],
            [1, 7, "Ajoelhe-se. Ele está precisando de energia para poder chegar completo ao nosso mundo, e com sua vinda ele trará o fim e o recomeço de todas as coisas!"],
            [1, 9, "DESISTA HUMANA, NADA PODE PARAR O MEU AMOR POR VOCÊS"],
            [2, 8, "Eu... não vou... resistir por muito tempo... essa luz dói..."]
        ];
    }

    if global.lutas == 5 {
        global.personagem_2 = 1; 
        dialogos = [
            [1, 9, "* O portal da Épsilon ruge. Vorath começa a se materializar, uma figura angelical mas assustadora. Um ser que deveria ser pureza e amor, corrompido por toda maldade humana."],
            [1, 9, "FINALMENTE... O AR DESTE MUNDO... TÃO DOCE E TÃO SUJO..."],
            [2, 1, "Parem! Iris, Bopi, K-Bum... olhem o tamanho daquela coisa!"],
            [2, 6, "Isso não parece um anjo, parece uma bomba prestes a detonar a realidade!"],
            [1, 9, "RAIMUNDO... O CATALISADOR. VENHA... ME ENTREGUE SUA ENERGIA E EU PROMETO... QUE NÃO HAVERÁ MAIS UM AMANHÃ NESSE MUNDO CRUEL."],
            [2, 7, "Mestre, o processo começou. A humanidade será unificada na sua luz!"],
            [1, 9, "SIM... TODOS SERÃO UM. TODOS SERÃO NADA. PREPAREM-SE PARA O MEU ABRAÇO FINAL!"]
        ];
        global.lutas = -1;
    }
}


//10 - FINAL
if global.capitulo == 10 {

    if global.lutas == 1 {
		global.personagem_1 = 6
        global.personagem_2 = 5
        dialogos = [
            [1, 6, "Bubble... eu nunca quis que terminasse assim. Você sabe disso."],
            [2, 5, "Você mentiu pra mim, Kael. A gente tinha uma conexão, mas você escolheu o lado da Épsilon."],
            [1, 6, "Eu escolhi proteger as pessoas! A sua irmã está sendo usada! Você sabe disso lá no fundo, não sabe?"],
            [2, 5, "Eu só queria salvá-la... mas entendo. Você também está preso em um papel que não escolheu."],
            [1, 6, "Então vamos terminar isso. Não como inimigos, mas como amigos que entenderam que os caminhos mudaram."],
            [2, 5, "Prepare-se, meu amigo. Eu não vou perder sem dar o meu melhor!"]
        ];
    }

    if global.lutas == 2 {
		global.personagem_1 = 3; 
        global.personagem_2 = 4;
        dialogos = [
            [2, 4, "Não se aproxime! Vorath vai me devolver o que é meu!"],
            [1, 3, "Frosty, olha pra mim! Faz dois anos que você está esperando. Se ele realmente quisesse, você já estaria curada."],
            [2, 4, "Ele está... ele está apenas esperando o momento certo!"],
            [1, 3, "Ele está esperando que você se desgaste até não restar nada. Você não é combustível, você é uma pessoa!"],
            [2, 4, "...Você acha mesmo?"],
            [1, 3, "Eu sei. Vamos lutar juntas para parar essa loucura. Você merece viver uma vida de verdade, e não ficar servindo a um falso deus!"]
        ];
    }

    if global.lutas == 3 {
		global.personagem_1 = 8
        global.personagem_2 = 7;
        dialogos = [
            [1, 8, "Chega de ilusões, Shade. Olhe para o que você causou!"],
            [2, 7, "A transição exige sacrifícios, Lisa. Você deveria entender isso melhor que ninguém."],
            [2, 9, "HORA DE TE LIVRAR DE TODA DOR PEQUENA."],
            [2, -1, "* Vorath dispara um feixe de luz pura em direção a Lisa, mas Bopi se joga na frente"],
            [2, 2, "Sistema... crítico... Lisa, proteja... os alunos..."],
            [2, -1, "* Bopi é desativado pelo impacto"],
            [1, 8, "BOPI! NÃO!"],
            [2, 7, "...Vorath! O que está pensando? você quase me atingiu!"],
        ];
    }

    if global.lutas == 4 {
		global.personagem_1 = 1
        global.personagem_2 = 9;
        dialogos = [
            [1, 1, "Acabou, Vorath. Você não é um anjo. Você é apenas uma sombra que se perdeu no próprio ódio."],
            [2, 9, "EU SOU A PAZ QUE VOCÊS NÃO CONSEGUEM ALCANÇAR! EU SOU O FIM DA DOR!"],
            [1, 1, "A dor faz parte da gente. Se você tirar isso, tira o que nos torna humanos. Eu não vou deixar você apagar a nossa história!"],
            [2, 9, "ENTÃO LUTE, CATALISADOR! MOSTRE-ME SE O SEU MUNDO MERECE O AMANHÃ!"],
            [1, 1, "Eu não luto para vencer você. Eu luto para que o meu mundo possa ter o direito de errar sozinho!"]
        ];
    }

    if global.lutas == 5 {
        global.personagem_2 = -1;
        dialogos = [
            [1, -1, "* A energia de Vorath se dissipa em partículas brilhantes após o golpe final de Raimundo."],
            [1, 1, "Você está livre agora, Vorath. Descanse."],
            [1, -1, "* Raimundo cai, exausto, enquanto o portal se fecha lentamente, consumindo a si mesmo."],
            [1, -1, ""],
            [1, 8, "O silêncio... é a primeira vez em dois anos que não parece um aviso de tragédia."],
            [2, 1, "A energia Rift enfraqueceu, Lisa. Sinto o corpo mais leve, como se o peso de Vorath evaporasse."],
            [1, 6, "A fonte secou. Consegui consertar os processadores do Bopi. Vai levar tempo, mas ele volta."],
            [2, 8, "Obrigada, Kael. Você foi nosso melhor espião. Manteve sua humanidade mesmo no caos."],
            [1, 5, "E nós? O que seremos agora? Eu e a Frosty... ainda somos o que somos."],
            [2, 4, "Bubble está certo. A energia em mim diminuiu, não sinto mais aquele frio constante, mas ainda sou um Rifter."],
            [1, 8, "Vocês não são armas, são sobreviventes. A Academia Nexus será o lugar onde aprenderão a controlar isso, não a temer."],
            [2, 4, "Estou aprendendo a viver um dia de cada vez. Sem ordens, sem planos de destruição. Só... viver."],
            [1, 1, "E o Shade? Depois de tudo o que ele fez, o que acontecerá com ele?"],
            [2, 6, "Ele se entregou. Está em uma clínica, confrontando o trauma de ter perdido os pais."],
            [1, 3, "Achei que nunca mais veríamos o sol sem a interferência dos portais."],
            [2, 2, "* Um som metálico ecoa dos destroços e um led vermelho começa a piscar ritmicamente"],
            [2, 2, "Sistema reiniciando... Nota: Nunca mais deixem crianças enfrentarem entidades sozinhas!"],
            [1, 1, "Bopi! Você voltou, nosso querido lata velha!"],
            [2, 2, "Raimundo... Iris... Vocês estão bem? Suas notas na academia melhoraram?"],
            [1, 3, "Acho que passamos no teste mais difícil de todos, professor."],
            [1, 5, "Vou ajudar na reconstrução. Quero garantir que ninguém precise usar seus poderes para sobreviver."],
            [2, 6, "Vou tirar férias das explosões. Trabalharei na engenharia da base, é bem mais seguro."],
            [1, 8, "Ganhamos uma segunda chance. O mundo está quebrado, mas agora temos ferramentas para consertá-lo."],
            [2, 1, "Que comece o futuro, então. Sem portais, sem todo aquele caos. Só nós."],
			[2, -1, ""],
            [1, -1, "* O grupo observa o sol nascer, o brilho da energia Rift diminuindo, mas ainda presente, no horizonte..."]
			]
        global.lutas = -1;
    }

}

//11 - Episodio especial
if global.capitulo == 11 {
    

    if global.lutas == 1 {
		global.personagem_1 = 1
        global.personagem_2 = 6
        dialogos = [
            [1, 1, "Atenção, pessoal! Regras simples: quem deixar a bola cair, paga o almoço de hoje!"],
            [2, 6, "Eu aceito o desafio! Mas cuidado, Raimundo, meu braço é movido a adrenalina!"],
            [1, 3, "Bubble, se você usar uma bolha de água pra amortecer a bola, eu te enterro na areia!"],
            [2, 5, "Ah, qual é, Iris! Eu sou um jogador honesto... na maior parte do tempo."],
            [1, 6, "* K-Bum se prepara para o saque com faíscas nas mãos * SAQUEM ESSA!"],
            [2, 2, "* Bopi entra no meio com um apito * NADA DISSO! Sem poderes dimensionais! Kael, guarde esse poder perigoso!"],
            [1, 6, "Ah, Bopi, você é muito chato! Assim perde a graça!"],
            [2, 1, "Perde a graça ou perde a praia inteira? Vamos, Iris, foco no jogo!"]
        ];
    }

    if global.lutas == 2 {
		global.personagem_1 = 4
        global.personagem_2 = 2
        dialogos = [
            [1, 2, "Lisa, calculei a tensão superficial da areia. Este castelo será indestrutível."],
            [2, 8, "Bopi, não precisa de cálculos de engenharia. É um castelo de areia, não uma fortaleza!"],
            [1, 4, "A minha torre vai ser melhor. Bubble, usa o gelo para estruturar o topo!"],
            [2, 5, "Fazendo! Com a estrutura de gelo e areia, nossa obra é uma obra de arte dimensional."],
            [1, 2, "A simetria deles é... irritantemente perfeita. Lisa, precisamos de um balde maior."],
            [2, 8, "Esqueça o balde, Bopi! Olha o tamanho da torre que a Frosty fez. Ela literalmente congelou a areia!"],
            [1, 4, "Viram? A perfeição exige um pouco de temperatura abaixo de zero!"],
            [2, 2, "Admito a derrota técnica. Mas o meu fosso de água tem uma vedação de alta precisão!"]
        ];
    }

    if global.lutas == 3 {
		global.personagem_1 = 1
        global.personagem_2 = 7
        dialogos = [
            [1, 6, "*K-Bum observa Shade com os braços cruzados* Sem truques, Shade. Um passo em falso e eu te mando de volta pra clínica."],
            [2, 7, "Kael, eu só quero competir honestamente. A reabilitação me ensinou a apreciar os prazeres da vida."],
            [1, 1, "Preparado, Shade? Até aquela bóia amarela. Quem perder carrega todas as nossas cadeiras de volta pro transporte."],
            [2, 7, "Um desafio justo. Espero que sua resistência física seja tão boa quanto a sua determinação, Raimundo."],
            [1, 6, "Eu estou de olho em você, Shade! Não pense em abrir portais pra encurtar caminho!"],
            [2, 7, "Apenas remada, Kael. Apenas remada. Prepare-se, Raimundo, estou chegando!"],
            [1, 1, "Não se eu chegar primeiro! Essas cadeiras vão ser suas hoje, Shade!"],
            [2, 6, "Lá vão eles... se ele tentar algum portal, eu juro que jogo ele de cabeça no oceano !"]
        ];
    }

    if global.lutas == 4 {
        global.personagem_2 = 2
        dialogos = [
            [1, 1, "AGORA! ATAQUE GERAL!"],
            [2, 2, "Alerta de umidade! Meus circuitos não foram feitos para guerrilha aquática!"],
            [1, 8, "Cuidado, Kael! O Shade está te flanqueando com um balde de água!"],
            [2, 7, "Achei você, Kael! Sinta o poder da água gelada da reabilitação!"],
            [1, 6, "Ei! Isso não vale, ele está usando pressão excessiva! Lisa, ajuda aqui!"],
            [2, 1, "Iris, mira no Bubble! Ele está distraído construindo aquele castelo!"],
            [2, 3, "Pode deixar vou atingir ele em cheio!"],
            [1, 5, "Ah não! Minha estrutura foi destruída! Frosty, me ajude em minha vingança!"],
            [1, 4, "Chega de vingança para mim, agora eu só quero relaxar um pouco...!"],
			[2, 1, "Dia de praia perfeito, pessoal! Depois de salvar o mundo, a gente merece um descanso, né? Ninguém pode negar que sabemos nos divertir!"],
            [1, -1, ""],
			[2, -1, ""],
			[1, -1, "* O sol se põe, deixando todos exaustos, encharcados e rindo sob o brilho da areia."]
        ];
        global.lutas = -1;
    }
}





}


















