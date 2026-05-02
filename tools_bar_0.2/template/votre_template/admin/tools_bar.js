/* ---------------------------------------------------- */
/* Auteur : Philippe MALADJIAN                          */
/* Version : 0.1                                        */
/* Date : 07/01/2006                                    */
/* License : GPL                                        */
/* ---------------------------------------------------- */
/*                                                      */
/* Changelog                                            */
/* - 0.1 : Création du projet                           */
/* ---------------------------------------------------- */

function bold() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    formulaire.content.value = texte + '[B][/B]';
    formulaire.content.focus();
    return;
}

function italic() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    formulaire.content.value = texte + '[I][/I]';
    formulaire.content.focus();
    return;
}

function under() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    formulaire.content.value = texte + '[U][/U]';
    formulaire.content.focus();
    return;
}

function color() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    var color ='';
    color = prompt("Entrer la couleur du texte :");
    if ((color == null) || (color == '')) {
        alert("Merci d'indiquer une couleur :\n - black;\n- white;\n- red;\n- ...");
        formulaire.content.value = texte;
        formulaire.content.focus();
    } else {
        formulaire.content.value = texte + '[color=' + color + '][/color]';
        formulaire.content.focus();
    }
    return;
}

function size() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    var size ='';
    size = prompt("Entrer la taille du texte :");
    if ((size == null) || (size == '')) {
        alert("Merci d'indiquer une valeur pour la taille du texte.");
        formulaire.content.value = texte;
        formulaire.content.focus();
    } else {
        formulaire.content.value = texte + '[size=' + size + '][/size]';
        formulaire.content.focus();
    }
    return;
}

function image() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    var image = '';
    image = prompt("Entrer l'adresse de l'image :");
    if ((image == null) || (image == '')) {
        alert("Merci d'indiquer l'adresse de l'image.");
        formulaire.content.value = texte;
        formulaire.content.focus();
    } else {
        formulaire.content.value = texte + '[IMG]' + image + '[/IMG]';
        formulaire.content.focus();
    }
    return;
}

function link() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    var url = '';
    var value_url = '';
    url = prompt("Entrer l'adresse du site :");
    if ((url == null) || (url == '')) {
        alert("Merci d'indiquer une adresse valide.");
        formulaire.content.value = texte;
        formulaire.content.focus();
    } else {
        value_url = prompt("Entrer un commentaire pour l'adresse");
        if ((value_url == null) || (value_url == '')) {
            formulaire.content.value = texte + '[URL=' + url + ']' + url + '[/URL]';
            formulaire.content.focus();
        } else {
            formulaire.content.value = texte + '[URL=' + url + ']' + value_url + '[/URL]';
            formulaire.content.focus();
        }
    }
    return;
}

function link_mail() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    var mail = '';
    mail = prompt("Entrer l'adresse e-mail :");
    if ((mail == null) || (mail == '')) {
        alert("Merci d'indiquer une adresse email valide.");
        formulaire.content.value = texte;
        formulaire.content.focus();
    } else {
        formulaire.content.value = texte + '[EMAIL]' + mail + '[/EMAIL]';
        formulaire.content.focus();
    }
    return;
}

function quote() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    formulaire.content.value = texte + '[QUOTE][/QUOTE]';
    formulaire.content.focus();
    return;
}

function code() {
    var formulaire = document.publie;
    var texte = formulaire.content.value;
    formulaire.content.value = texte + '[CODE][/CODE]';
    formulaire.content.focus();
    return;
}

