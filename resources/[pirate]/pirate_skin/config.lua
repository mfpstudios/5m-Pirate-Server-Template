Config = {}

-- Hier definierst du die "Piraten Outfits" im historischen 18. Jhd. Stil.
-- Komplett ohne moderne Kleidungsteile.
Config.Outfits = {
    -- ==========================================
    -- MÄNNLICHE PIRATEN (mp_m_freemode_01)
    -- ==========================================
    {
        name = "Captain Frontier (Gelb)",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},   -- Maske (Keine)
            {id = 3, drawable = 11, texture = 0},  -- Arme/Torso (Passend für langen Mantel)
            {id = 4, drawable = 145, texture = 0}, -- Hose (Historische Frontier-Kniebundhose)
            {id = 6, drawable = 99, texture = 0},  -- Schuhe (Klobige Piraten-Lederstiefel)
            {id = 7, drawable = 0, texture = 0},   -- Accessoires (Keine)
            {id = 8, drawable = 15, texture = 0},  -- Unterhemd (Unsichtbar/Leer)
            {id = 11, drawable = 384, texture = 0} -- Jacke (Offizieller gelber Frontier-Kapitänsmantel)
        },
        props = {
            {id = 0, drawable = 149, texture = 0}  -- Hut (Klassischer Tricorn / Dreispitz)
        }
    },
    {
        name = "Captain Buccaneer (Schwarz-Rot)",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 11, texture = 0},
            {id = 4, drawable = 159, texture = 0}, -- Hose (Buccaneer-Stil)
            {id = 6, drawable = 112, texture = 0}, -- Schuhe (Buccaneer-Lederstiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 15, texture = 0},
            {id = 11, drawable = 432, texture = 0} -- Jacke (Schwerer Buccaneer-Mantel)
        },
        props = {
            {id = 0, drawable = 168, texture = 0}  -- Hut (Großer, verzierter Buccaneer-Piratenhut)
        }
    },
    {
        name = "Klassischer Piraten-Kapitän",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 11, texture = 0},
            {id = 4, drawable = 145, texture = 1}, -- Hose (Dunkle Kniebundhose Variant)
            {id = 6, drawable = 99, texture = 1},  -- Schuhe (Dunkle Lederstiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 15, texture = 0},
            {id = 11, drawable = 384, texture = 1} -- Jacke (Frontier-Mantel in alternativer dunkler Textur)
        },
        props = {
            {id = 0, drawable = 149, texture = 1}  -- Hut (Schwarzer Dreispitz)
        }
    },
    {
        name = "Einäugiger Maat",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 111, texture = 0}, -- Maske (Echte Augenklappe!)
            {id = 3, drawable = 15, texture = 0},  -- Arme (Nackt/Frei für Hemd)
            {id = 4, drawable = 95, texture = 0},  -- Hose (Zerschlissene, weite Stoffhose)
            {id = 6, drawable = 70, texture = 0},  -- Schuhe (Alte, abgewetzte Halbschuhe)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 15, texture = 0},
            {id = 11, drawable = 317, texture = 0} -- Jacke (Weites, historisches Leinenhemd komplett offen)
        },
        props = {
            {id = 0, drawable = 118, texture = 0}  -- Hut (Kopftuch / Bandana im Piratenstil)
        }
    },
    {
        name = "Deckschrubber (Matrose)",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 0, texture = 0},   -- Arme (Normal)
            {id = 4, drawable = 95, texture = 12}, -- Hose (Dreckige, weite Arbeiterhose)
            {id = 6, drawable = 66, texture = 4},  -- Schuhe (Zerrissene Lederschuhe oder Barfuß-Optik)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 15, texture = 0},
            {id = 11, drawable = 241, texture = 1} -- Jacke (Einfaches, schmutziges Stoffoberteil ohne Knöpfe)
        },
        props = {
            {id = 0, drawable = -1, texture = 0}  -- Kein Hut (Barhäuptig)
        }
    },
    {
        name = "Piraten-Quartiermeister",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 1, texture = 0},   -- Arme 
            {id = 4, drawable = 22, texture = 1},  -- Hose (Schlichte Tuchhose)
            {id = 6, drawable = 25, texture = 0},  -- Schuhe (Historische Schnallen-Lederstiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 15, texture = 0},
            {id = 11, drawable = 143, texture = 0} -- Jacke (Klassische historische Stoffweste über Hemd)
        },
        props = {
            {id = 0, drawable = 118, texture = 4}  -- Hut (Alternatives farbiges Kopftuch)
        }
    },
    {
        name = "Royal Navy Offizier",
        model = "mp_m_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 11, texture = 0},
            {id = 4, drawable = 22, texture = 0},  -- Hose (Gepflegte weiße Stoffhose)
            {id = 6, drawable = 10, texture = 0},  -- Schuhe (Poliere schwarze Offiziersstiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 15, texture = 0},
            {id = 11, drawable = 384, texture = 2} -- Jacke (Frontier-Mantel in edler Royal-Navy-Blau/Rot Textur)
        },
        props = {
            {id = 0, drawable = 149, texture = 2}  -- Hut (Edler Navy-Dreispitz mit weißer Borte)
        }
    },

    -- ==========================================
    -- WEIBLICHE PIRATEN (mp_f_freemode_01)
    -- ==========================================
    {
        name = "Piraten-Königin Frontier",
        model = "mp_f_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 14, texture = 0},  -- Arme (Passend für weiblichen langen Mantel)
            {id = 4, drawable = 151, texture = 0}, -- Hose (Weibliche Frontier-Kniebundhose)
            {id = 6, drawable = 103, texture = 0}, -- Schuhe (Weibliche Piraten-Lederstiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 14, texture = 0},
            {id = 11, drawable = 407, texture = 0} -- Jacke (Weiblicher Frontier-Kapitänsmantel in Gelb)
        },
        props = {
            {id = 0, drawable = 148, texture = 0}  -- Hut (Weiblicher Tricorn / Dreispitz)
        }
    },
    {
        name = "Piraten-Königin Buccaneer",
        model = "mp_f_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 14, texture = 0},
            {id = 4, drawable = 165, texture = 0}, -- Hose (Weibliche Buccaneer-Hose)
            {id = 6, drawable = 116, texture = 0}, -- Schuhe (Weibliche Buccaneer-Stiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 14, texture = 0},
            {id = 11, drawable = 451, texture = 0} -- Jacke (Weiblicher schwerer Buccaneer-Mantel)
        },
        props = {
            {id = 0, drawable = 167, texture = 0}  -- Hut (Großer weiblicher Buccaneer-Hut)
        }
    },
    {
        name = "Piraten-Braut (Freibeuterin)",
        model = "mp_f_freemode_01",
        components = {
            {id = 1, drawable = 111, texture = 0}, -- Maske (Augenklappe für Frauen)
            {id = 3, drawable = 4, texture = 0},   -- Arme (Frei für Schnürhemd)
            {id = 4, drawable = 98, texture = 0},  -- Hose (Alte, weite Stoffhose)
            {id = 6, drawable = 73, texture = 0},  -- Schuhe (Historische flache Lederschuhe)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 14, texture = 0},
            {id = 11, drawable = 331, texture = 0} -- Jacke (Weites, historisches Schnürhemd/Bluse)
        },
        props = {
            {id = 0, drawable = 117, texture = 0}  -- Hut (Kopftuch / Bandana für Frauen)
        }
    },
    {
        name = "Royal Navy Lady",
        model = "mp_f_freemode_01",
        components = {
            {id = 1, drawable = 0, texture = 0},
            {id = 3, drawable = 14, texture = 0},
            {id = 4, drawable = 23, texture = 0},  -- Hose (Weiße feine Frauen-Stoffhose)
            {id = 6, drawable = 25, texture = 0},  -- Schuhe (Schwarze hohe Glattlederstiefel)
            {id = 7, drawable = 0, texture = 0},
            {id = 8, drawable = 14, texture = 0},
            {id = 11, drawable = 407, texture = 2} -- Jacke (Weiblicher Mantel in Navy-Blau/Rot)
        },
        props = {
            {id = 0, drawable = 148, texture = 2}  -- Hut (Edler Frauen-Dreispitz in Navy-Farbe)
        }
    }
}
