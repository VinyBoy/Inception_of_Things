Dans le Vagrantfile  on va creer deux machine virtuelles

On a en variable declarer
- mon login
- ip du server
- ip worker
- nom du reseau

On a une recette du provider (Libvirt)
Qui va donner les options de creation de nos machines
- cpu
- driver
- memoire


On creer un token k3s qui permettra au worker de rejoindre le cluster kubernestes ce token participe au mecanisme d'authentification

k3s dispose de deux token different

1 - server token -> permet de joindre des serveurs et des agents

2 - agent token - permet uniquement de joidnre des agents

1- Un serveur 

- On lui donne un nom
- On lui administre un reseau
- On lui fais du provisionning (Ce que l'on va mettre dedans)
    - A partir d'un scripts exterieur 
    - On definit un env et le script vas pouvoir l'utiliser pour acceder au var
        -> Ip du serv
        -> LE tOKEN K3S

1.1 Le script de provisionning

- On met a jour les dependances
- On vberifie que l'ip machine correspond a l'ip de l'environnement si oui
- On installe k3s en lui fournissant 
    1 - l'ip de la machine
    2 - L'interface utiliser par flannel
    3 - ajout de l'ip au certificat tls du serv
    4 - on desactive le controle ingress
    5 - desactive le load balancer 




2 - Un worker 

- On lui donne un nom
- On lui administre un reseau
- On lui fais du provisionning (Ce que l'on va mettre dedans)
    - A partir d'un scripts exterieur 
    - On definit un env et le script vas pouvoir l'utiliser pour acceder au var
        -> Ip du WORKER
        -z L'URL k3s
        -> LE tOKEN K3S

2.1 Le script de provisionning
