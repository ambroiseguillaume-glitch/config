#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 🛢️ Configuration Base de données Greenplum
# Extensions + drivers + connexions pré-configurées
# ═══════════════════════════════════════════════════════════════

echo "🛢️ Configuration Greenplum Database..."

# Fonction d'installation
install_extension() {
    local ext_id=$1
    local ext_name=$2
    echo -n "🛢️  $ext_name... "
    if "$CODE_CMD" --install-extension "$ext_id" --force > /dev/null 2>&1; then
        echo "✅"
    else
        echo "❌"
    fi
}

# ═══════════════════════════════════════════════════════════════
# 🛢️ EXTENSIONS DATABASE
# ═══════════════════════════════════════════════════════════════
echo "━━━ Extensions Base de données ━━━"
install_extension "cweijan.vscode-database-client2" "Database Client"
install_extension "ms-ossdata.vscode-postgresql" "PostgreSQL"
install_extension "ms-mssql.sql-database-projects" "SQL Database Projects"
echo ""

# ═══════════════════════════════════════════════════════════════
# 🔧 CONFIGURATION DATABASE CLIENT
# ═══════════════════════════════════════════════════════════════
echo "━━━ Configuration Database Client ━━━"

# Demander si on veut configurer Greenplum
echo ""
read -p "🛢️  Veux-tu configurer une connexion Greenplum ? (o/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[OoYy]$ ]]; then
    echo "⏭️  Configuration Greenplum ignorée"
else
    # Créer le dossier de configuration Database Client
    DB_CONFIG_DIR="$HOME/.vscode/extensions/database-client"
    mkdir -p "$DB_CONFIG_DIR"

    # Fonction pour configurer une connexion
    configure_connection() {
        local conn_num=$1
        echo ""
        echo "━━━ Configuration connexion Greenplum #$conn_num ━━━"

        # Demander les infos de connexion
        read -p "📍 Nom de la connexion : " conn_name
        read -p "🌐 Host (serveur) : " host
        read -p "🔌 Port (défaut 5432) : " port
        port=${port:-5432}
        read -p "👤 Utilisateur : " username
        read -p "🔑 Mot de passe : " -s password
        echo
        read -p "🗄️  Base de données : " database

        # Créer le fichier de connexion
        cat > "$DB_CONFIG_DIR/greenplum_${conn_num}_${conn_name// /_}.json" << EOF
{
    "name": "$conn_name",
    "host": "$host",
    "port": $port,
    "user": "$username",
    "password": "$password",
    "database": "$database",
    "dbType": "PostgreSQL",
    "encoding": "utf8",
    "timezone": "+00:00",
    "connectionTimeout": 60000,
    "requestTimeout": 60000,
    "ssl": false,
    "useSSL": false,
    "usingSSH": false,
    "certPath": "",
    "encrypt": false,
    "readonly": false,
    "global": false,
    "includeDatabases": [],
    "excludeDatabases": [],
    "notes": "Connexion Greenplum configurée automatiquement"
}
EOF

        echo "✅ Connexion '$conn_name' sauvée"
        echo "📁 Fichier: ~/.vscode/extensions/database-client/greenplum_${conn_num}_${conn_name// /_}.json"
    }

    # Configurer première connexion
    configure_connection 1

    # Demander pour connexions supplémentaires
    conn_count=2
    while true; do
        echo ""
        read -p "🔄 Veux-tu configurer une autre connexion Greenplum ? (o/n) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[OoYy]$ ]]; then
            break
        fi

        configure_connection $conn_count
        ((conn_count++))
    done

    echo ""
    echo "✅ Configuration(s) Greenplum créée(s)"
    echo "📋 Fichiers sauvés dans: $DB_CONFIG_DIR/"
fi

# ═══════════════════════════════════════════════════════════════
# 📝 SNIPPETS SQL GREENPLUM
# ═══════════════════════════════════════════════════════════════
echo "━━━ Snippets SQL Greenplum ━━━"

# Déterminer le chemin des snippets
SNIPPETS_PATH=""
if [ -d "$HOME/.vscode-server" ]; then
    SNIPPETS_PATH="$HOME/.vscode-server/data/Machine/snippets"
elif [ -d "$HOME/.config/Code" ]; then
    SNIPPETS_PATH="$HOME/.config/Code/User/snippets"
fi

if [ -n "$SNIPPETS_PATH" ]; then
    mkdir -p "$SNIPPETS_PATH"

    # Snippets SQL pour Greenplum
    cat > "$SNIPPETS_PATH/sql.json" << 'EOF'
{
    "Greenplum Select Basic": {
        "prefix": "gp-select",
        "body": [
            "SELECT ${1:columns}",
            "FROM ${2:schema}.${3:table}",
            "WHERE ${4:condition}",
            "LIMIT ${5:100};"
        ],
        "description": "Greenplum basic SELECT query"
    },

    "Greenplum Distribution Key": {
        "prefix": "gp-distkey",
        "body": [
            "-- Table avec clé de distribution",
            "CREATE TABLE ${1:schema}.${2:table_name} (",
            "    ${3:column1} ${4:data_type},",
            "    ${5:column2} ${6:data_type}",
            ")",
            "DISTRIBUTED BY (${7:distribution_column});"
        ],
        "description": "Greenplum table with distribution key"
    },

    "Greenplum Partition Table": {
        "prefix": "gp-partition",
        "body": [
            "-- Table partitionnée par range",
            "CREATE TABLE ${1:schema}.${2:table_name} (",
            "    ${3:id} SERIAL,",
            "    ${4:date_column} DATE,",
            "    ${5:data_column} ${6:data_type}",
            ")",
            "DISTRIBUTED BY (${7:id})",
            "PARTITION BY RANGE (${8:date_column})",
            "(",
            "    PARTITION p1 START (DATE '${9:2024-01-01}') END (DATE '${10:2024-02-01}'),",
            "    PARTITION p2 START (DATE '${11:2024-02-01}') END (DATE '${12:2024-03-01}')",
            ");"
        ],
        "description": "Greenplum partitioned table by range"
    },

    "Greenplum Analyze Stats": {
        "prefix": "gp-analyze",
        "body": [
            "-- Analyse des statistiques",
            "ANALYZE ${1:schema}.${2:table_name};",
            "",
            "-- Voir les statistiques",
            "SELECT schemaname, tablename, attname, n_distinct, correlation",
            "FROM pg_stats",
            "WHERE schemaname = '${3:schema}' AND tablename = '${4:table_name}';"
        ],
        "description": "Greenplum analyze table statistics"
    },

    "Greenplum External Table": {
        "prefix": "gp-external",
        "body": [
            "-- Table externe pour CSV",
            "CREATE EXTERNAL TABLE ${1:schema}.${2:ext_table_name} (",
            "    ${3:column1} ${4:data_type},",
            "    ${5:column2} ${6:data_type}",
            ")",
            "LOCATION ('file://${7:server}${8:/path/to/file.csv}')",
            "FORMAT 'CSV' (HEADER DELIMITER '${9:,}');"
        ],
        "description": "Greenplum external table for CSV files"
    },

    "Greenplum Performance Query": {
        "prefix": "gp-perf",
        "body": [
            "-- Requêtes en cours d'exécution",
            "SELECT",
            "    pid,",
            "    now() - pg_stat_activity.query_start AS duration,",
            "    query,",
            "    state",
            "FROM pg_stat_activity",
            "WHERE (now() - pg_stat_activity.query_start) > interval '${1:5 minutes}'",
            "ORDER BY duration DESC;"
        ],
        "description": "Greenplum performance monitoring query"
    },

    "Greenplum Geo Query": {
        "prefix": "gp-geo",
        "body": [
            "-- Requête géospatiale (si PostGIS installé)",
            "SELECT",
            "    ${1:id},",
            "    ${2:name},",
            "    ST_AsText(${3:geom_column}) as geometry_wkt,",
            "    ST_X(${4:geom_column}) as longitude,",
            "    ST_Y(${5:geom_column}) as latitude",
            "FROM ${6:schema}.${7:geo_table}",
            "WHERE ST_DWithin(",
            "    ${8:geom_column},",
            "    ST_GeomFromText('POINT(${9:lon} ${10:lat})', 4326),",
            "    ${11:distance_meters}",
            ")",
            "LIMIT ${12:100};"
        ],
        "description": "Greenplum geospatial query with PostGIS"
    }
}
EOF

    echo "✅ Snippets SQL Greenplum créés dans $SNIPPETS_PATH/sql.json"
else
    echo "⚠️  Impossible de créer les snippets"
fi

# ═══════════════════════════════════════════════════════════════
# 📋 GUIDE DE CONNEXION
# ═══════════════════════════════════════════════════════════════
echo "━━━ Guide de connexion ━━━"

cat > "$HOME/greenplum_connection_guide.md" << 'EOF'
# 🛢️ Guide de Connexion Greenplum

## 🔧 Configuration dans VS Code

### 1. Extension Database Client
L'extension `Database Client` est installée et configurée pour Greenplum.

### 2. Connexions pré-configurées
Si tu as configuré des connexions pendant l'installation, elles sont sauvées et prêtes à utiliser.

### 3. Connexion manuelle
- **Type** : PostgreSQL (Greenplum est compatible PostgreSQL)
- **Host** : Votre serveur Greenplum
- **Port** : 5432 (par défaut)
- **Database** : Nom de votre base
- **User/Password** : Vos identifiants

## 🗺️ Requêtes Géospatiales

Si PostGIS est installé sur Greenplum :

```sql
-- Vérifier PostGIS
SELECT postgis_version();

-- Créer une table géo
CREATE TABLE locations (
    id SERIAL,
    name VARCHAR(100),
    geom GEOMETRY(POINT, 4326)
) DISTRIBUTED BY (id);

-- Insérer des points
INSERT INTO locations (name, geom)
VALUES ('Paris', ST_GeomFromText('POINT(2.3522 48.8566)', 4326));
```

## 📊 Snippets disponibles

Tapez dans un fichier .sql :
- `gp-select` → SELECT basique
- `gp-distkey` → Table avec clé distribution
- `gp-partition` → Table partitionnée
- `gp-external` → Table externe CSV
- `gp-geo` → Requête géospatiale
- `gp-perf` → Monitoring performance

## 🔗 Connexion rapide

1. Ouvrir Database Client (icône dans la sidebar)
2. Clic "+ New Connection"
3. Choisir "PostgreSQL"
4. Remplir les informations de connexion
5. Test Connection → Save

## 📝 Optimisations Greenplum

```sql
-- Distribution des données
DISTRIBUTED BY (colonne_clé)

-- Partitioning par date
PARTITION BY RANGE (date_column)

-- Statistiques importantes
ANALYZE ma_table;

-- Monitoring des requêtes lentes
SELECT * FROM gp_toolkit.gp_resqueue_status;
```
EOF

echo "✅ Guide de connexion créé : ~/greenplum_connection_guide.md"

# ═══════════════════════════════════════════════════════════════
# 🔧 CONFIGURATION DRIVER POSTGRESQL
# ═══════════════════════════════════════════════════════════════
echo "━━━ Configuration driver PostgreSQL ━━━"

# Note : Database Client a ses propres drivers intégrés
echo "ℹ️  Database Client utilise des drivers intégrés pour PostgreSQL/Greenplum"
echo "   Aucune installation de driver supplémentaire nécessaire"

echo ""
echo "✅ Configuration Greenplum terminée !"
echo ""
echo "🛢️  Extensions installées :"
echo "   • Database Client (client universel)"
echo "   • PostgreSQL (support spécialisé)"
echo "   • SQL Database Projects"
echo ""
echo "📝 Fichiers créés :"
if [ -d "$DB_CONFIG_DIR" ] && [ "$(ls -A $DB_CONFIG_DIR/greenplum_*.json 2>/dev/null)" ]; then
    echo "   • Connexions Greenplum : $DB_CONFIG_DIR/greenplum_*.json"
else
    echo "   • Aucune connexion configurée (ignoré par l'utilisateur)"
fi
echo "   • Snippets SQL : ~/.../snippets/sql.json"
echo "   • Guide : ~/greenplum_connection_guide.md"
echo ""
echo "🔗 Prochaines étapes :"
echo "   1. Ouvrir Database Client dans VS Code"
if [ -d "$DB_CONFIG_DIR" ] && [ "$(ls -A $DB_CONFIG_DIR/greenplum_*.json 2>/dev/null)" ]; then
    echo "   2. Tes connexions sont pré-configurées !"
    echo "   3. Clic sur une connexion pour te connecter"
else
    echo "   2. Créer nouvelle connexion PostgreSQL manuellement"
    echo "   3. Renseigner host/port/user/database Greenplum"
fi
echo "   4. Tester la connexion"
echo "   5. Utiliser les snippets SQL (gp-*)"
