/*
----------------------------------------------------
 Auteur : Philippe MALADJIAN
 Version : 0.1
 Date : 07/01/2006
 License : GPL
 ----------------------------------------------------

 Changelog
 - 0.1 : Création du projet

 ToDo
 - ajouter <font size=""></font>
 - ajouter <a href="testlien.html"
           alt="test alt"
           title="test name">test lien</a>
 - ajouter <img src=""
           title="test title"
           alt="test alt">
 - ajouter <ol>
             <li>num 1
             <li>num 2
           </ol>
 - ajouter <hr>
 ----------------------------------------------------
*/

function up_area() {
    var formulaire = document.cat_unitaire;
    formulaire.comment.rows = formulaire.comment.rows + 5
}

function down_area() {
    var formulaire = document.cat_unitaire;
    formulaire.comment.rows = formulaire.comment.rows - 5
}

function paragraph() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<p></p>';
    formulaire.comment.focus();
    return;
}

function bold() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<strong></strong>';
    formulaire.comment.focus();
    return;
}

function italic() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<i></i>';
    formulaire.comment.focus();
    return;
}

function under() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<u></u>';
    formulaire.comment.focus();
    return;
}

function barre() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<s></s>';
    formulaire.comment.focus();
    return;
}

function head_1() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<h1></h1>';
    formulaire.comment.focus();
    return;
}

function head_2() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<h2></h2>';
    formulaire.comment.focus();
    return;
}

function head_3() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<h3></h3>';
    formulaire.comment.focus();
    return;
}

function head_4() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<h4></h4>';
    formulaire.comment.focus();
    return;
}

function head_5() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<h5></h5>';
    formulaire.comment.focus();
    return;
}

function head_6() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<h6></h6>';
    formulaire.comment.focus();
    return;
}

function blockquote() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<blockquote></blockquote>';
    formulaire.comment.focus();
    return;
}

function code() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<code></code>';
    formulaire.comment.focus();
    return;
}

function comment() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<cite></cite>';
    formulaire.comment.focus();
    return;
}

function paragraph() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<p></p>';
    formulaire.comment.focus();
    return;
}

function sub_text() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<sub></sub>';
    formulaire.comment.focus();
    return;
}

function sup_text() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<sup></sup>';
    formulaire.comment.focus();
    return;
}

function list() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    formulaire.comment.value = texte + '<ul>\n<li>Ajouter votre texte ici</li>\n</ul>';
    formulaire.comment.focus();
    return;
}

function link() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    var url = '';
    var value_url = '';
    url = prompt("Entrer l'adresse du site :");
    if ((url == null) || (url == '')) {
        alert("Merci d'indiquer une adresse valide.");
        formulaire.comment.value = texte;
        formulaire.comment.focus();
    } else {
        value_url = prompt("Entrer une description pour l'adresse");
        if ((value_url == null) || (value_url == '')) {
            formulaire.comment.value = texte + '<a href="' + url + '" alt="' + url + '" title="' + url + '">' + url + '</a>';
            formulaire.comment.focus();
        } else {
            formulaire.comment.value = texte + '<a href="' + url + '" alt="' + value_url + '" title="' + value_url + '">' + value_url + '</a>';
            formulaire.comment.focus();
        }
    }
    return;
}

function email_link() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    var mail = '';
    mail = prompt("Entrer l'adresse e-mail :");
    if ((mail == null) || (mail == '')) {
        alert("Merci d'indiquer une adresse email valide.");
        formulaire.comment.value = texte;
        formulaire.comment.focus();
    } else {
        formulaire.comment.value = texte + '<a href="mailto:' + mail + '">' + mail + '</a>';
        formulaire.comment.focus();
    }
    return;
}

function image_link() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    var image = '';
    image = prompt("Entrer l'adresse de l'image :");
    if ((image == null) || (image == '')) {
        alert("Merci d'indiquer l'adresse de l'image.");
        formulaire.comment.value = texte;
        formulaire.comment.focus();
    } else {
        formulaire.comment.value = texte + '<img src="' + image + '" alt="' + image + '" title="' + image + '">';
        formulaire.comment.focus();
    }
    return;
}

/*
function color() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    var color ='';
    color = prompt("Entrer la couleur du texte :");
    if ((color == null) || (color == '')) {
        alert("Merci d'indiquer une couleur :\n - black;\n- white;\n- red;\n- ...");
        formulaire.comment.value = texte;
        formulaire.comment.focus();
    } else {
        formulaire.comment.value = texte + '[color=' + color + '][/color]';
        formulaire.comment.focus();
    }
    return;
}

function size() {
    var formulaire = document.cat_unitaire;
    var texte = formulaire.comment.value;
    var size ='';
    size = prompt("Entrer la taille du texte :");
    if ((size == null) || (size == '')) {
        alert("Merci d'indiquer une valeur pour la taille du texte.");
        formulaire.comment.value = texte;
        formulaire.comment.focus();
    } else {
        formulaire.comment.value = texte + '[size=' + size + '][/size]';
        formulaire.comment.focus();
    }
    return;
}*/