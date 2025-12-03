touch journal.log
sudo apt update
sudo apt upgrade -y
echo "Mise à jour des paquets déja présents" | tee journal.log
paquets=(curl git zsh vim tar gzip)


for i in $(dpkg-query -l | tail -n +6 |awk '{print $2}') ; do
	echo "$i" >> paquets_installes.txt
done



for i in "${paquets[@]}" ; do
	if ! grep -qx "$i" paquets_installes.txt; then
		sudo apt-get install -y $i
		echo "Téléchargement du paquet $i" | tee -a journal.log
	else
		echo "$i déjà installé" | tee -a journal.log
	fi
done

mail=galvao_h@etna-alternance.net
login=galvao_h
echo "Configuration git en cours" | tee -a journal.log
git config --global user.name "$login"
git config --global user.email "$mail"
ssh-keygen -t rsa -C "$mail" -f  ~/.ssh/id_rsa -q -N ""


if [ "$(git config --global user.name)" = "$login" ]; then
	echo "Nom d'utilisateur bien pris en compte" | tee -a journal.log
else
	echo "Nom d'utilisateur non pris en compte" | tee -a journal.log
fi



if [ "$(git config --global user.email)" = "$mail" ]; then
        echo "Adresse Email bien prise en compte" | tee -a journal.log
else
        echo "Adresse Email non prise en compte" | tee -a journal.log
fi


if [ -f ~/.ssh/id_rsa.pub ]; then
	echo "La clef ssh a bien été créee" | tee -a journal.log
else
	echo "La clef ssh n'a pas été créee" | tee -a journal.log
fi

touch ~/.zshrc
sudo chsh -s $(which zsh)

if [ "$(ps -p $$ -o comm=)" = "zsh" ];then
	echo "Changement de shell effectué" | tee -a journal.log
else
	echo "Il y a eu un probleme dans le changement de shell" | tee -a journal.log
fi

if [ ! -d ~/.oh-my-zsh ]; then
	echo "oh-my-zsh n'est pas installé" | tee -a journal.log
	sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
	echo "oh-my-zsh a bien été installé" | tee -a journal.log
else
        echo "oh-my-zsh est bien installé" | tee -a journal.log
fi

exec zsh
