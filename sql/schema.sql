CREATE TABLE Sites (
    code_site VARCHAR(50),
    nom_site VARCHAR(50),
    ville VARCHAR(50),
    adresse VARCHAR(50),
    PRIMARY KEY (code_site)
);

CREATE TABLE Services (
    code_services INT AUTO_INCREMENT,
    nom_service VARCHAR(50),
    budget_annuel VARCHAR(50),
    PRIMARY KEY (code_services)
);

CREATE TABLE Collaborateurs (
    matricule VARCHAR(50),
    nom VARCHAR(50),
    `prénom` VARCHAR(50),
    email_professionnel VARCHAR(50),
    telephone_interne VARCHAR(50),
    date_embauche VARCHAR(50),
    code_services INT,
    PRIMARY KEY (matricule),
    FOREIGN KEY (code_services) REFERENCES Services(code_services)
);

CREATE TABLE `Catégories` (
    id_categorie VARCHAR(50),
    libelle VARCHAR(50),
    duree_amortissement_ans VARCHAR(50),
    PRIMARY KEY (id_categorie)
);

CREATE TABLE Fournisseurs (
    Id_Fournisseurs INT AUTO_INCREMENT,
    raison_sociale VARCHAR(50),
    contact_email VARCHAR(50),
    telephone VARCHAR(50),
    delai_livraison_jours VARCHAR(50),
    PRIMARY KEY (Id_Fournisseurs)
);

CREATE TABLE `Équipements` (
    num_serie VARCHAR(50),
    marque VARCHAR(50),
    modele VARCHAR(50),
    date_achat VARCHAR(50),
    prix_achat_ht VARCHAR(50),
    date_fin_garantie VARCHAR(50),
    etat VARCHAR(50),
    id_categorie VARCHAR(50),
    Id_Fournisseurs INT,
    code_site VARCHAR(50),
    PRIMARY KEY (num_serie),
    FOREIGN KEY (id_categorie) REFERENCES `Catégories`(id_categorie),
    FOREIGN KEY (Id_Fournisseurs) REFERENCES Fournisseurs(Id_Fournisseurs),
    FOREIGN KEY (code_site) REFERENCES Sites(code_site)
);

CREATE TABLE Affectations (
    id_affectation VARCHAR(50),
    date_restitution VARCHAR(50),
    matricule VARCHAR(50),
    num_serie VARCHAR(50),
    PRIMARY KEY (id_affectation),
    FOREIGN KEY (matricule) REFERENCES Collaborateurs(matricule),
    FOREIGN KEY (num_serie) REFERENCES `Équipements`(num_serie)
);

CREATE TABLE Tickets (
    num_ticket VARCHAR(50),
    date_ouverture VARCHAR(50),
    description_panne VARCHAR(50),
    niveau_urgence VARCHAR(50),
    statut VARCHAR(50),
    date_cloture VARCHAR(50),
    num_serie VARCHAR(50) NULL,
    PRIMARY KEY (num_ticket),
    FOREIGN KEY (num_serie) REFERENCES `Équipements`(num_serie)
);

CREATE TABLE Logiciels (
    id_logiciel VARCHAR(50),
    nom_logiciel VARCHAR(50),
    editeur VARCHAR(50),
    version VARCHAR(50),
    type_licence VARCHAR(50),
    PRIMARY KEY (id_logiciel)
);

CREATE TABLE Ouvrir (
    matricule VARCHAR(50),
    num_ticket VARCHAR(50),
    PRIMARY KEY (matricule, num_ticket),
    FOREIGN KEY (matricule) REFERENCES Collaborateurs(matricule),
    FOREIGN KEY (num_ticket) REFERENCES Tickets(num_ticket)
);

CREATE TABLE Installer (
    num_serie VARCHAR(50),
    id_logiciel VARCHAR(50),
    PRIMARY KEY (num_serie, id_logiciel),
    FOREIGN KEY (num_serie) REFERENCES `Équipements`(num_serie),
    FOREIGN KEY (id_logiciel) REFERENCES Logiciels(id_logiciel)
);

CREATE TABLE Travaille (
    code_site VARCHAR(50),
    matricule VARCHAR(50),
    PRIMARY KEY (code_site, matricule),
    FOREIGN KEY (code_site) REFERENCES Sites(code_site),
    FOREIGN KEY (matricule) REFERENCES Collaborateurs(matricule)
);


