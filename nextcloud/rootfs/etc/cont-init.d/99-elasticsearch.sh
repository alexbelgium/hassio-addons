#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# shellcheck disable=SC2086
set -e

# Runs only after initialization done
# shellcheck disable=SC2128
if [ ! -f /app/www/public/occ ]; then cp /etc/cont-init.d/"$(basename "${BASH_SOURCE}")" /scripts/ && exit 0; fi

# Only execute if installed
if [ -f /notinstalled ]; then exit 0; fi

# Specify launcher
LAUNCHER="sudo -u abc php /app/www/public/occ"

if ! bashio::config.true 'Full_Text_Search'; then
    echo "Full_Text_Search option not set"
    exit 0
fi

############
# BASED ON #
#################################################################################
# https://raw.githubusercontent.com/nextcloud/vm/master/apps/fulltextsearch.sh  #
# T&M Hansson IT AB © - 2021, https://www.hanssonit.se/                         #
# SwITNet Ltd © - 2021, https://switnet.net/                                    #
#################################################################################

# Install the apps if needed, and enable them
echo "Installing Full Text Search"
for app in fulltextsearch fulltextsearch_elasticsearch files_fulltextsearch; do
    if ! $LAUNCHER app:enable $app; then
        bashio::log.warning "The Nextcloud app $app could not be installed. Full Text Search is not available"
        exit 0
    fi
done

# Server. The default value of the option is only an example
echo "... settings apps"
HOST=$(bashio::config 'elasticsearch_server')
if ! bashio::config.has_value 'elasticsearch_server' || [ "$HOST" = "<ip:port>" ]; then
    HOST=$($LAUNCHER config:app:get fulltextsearch_elasticsearch elastic_host || true)
    if [ -z "$HOST" ]; then
        HOST=http://db21ed7f-elasticsearch:9200
        bashio::log.warning "Please define elasticsearch server url in addon options. Default value of $HOST will be used"
    fi
fi
$LAUNCHER fulltextsearch_elasticsearch:configure "{\"elastic_host\":\"$HOST\"}" > /dev/null

# Other settings, at first setup only
if [ -z "$($LAUNCHER config:app:get fulltextsearch_elasticsearch elastic_index)" ]; then
    $LAUNCHER fulltextsearch:configure '{"search_platform":"OCA\\FullTextSearch_Elasticsearch\\Platform\\ElasticSearchPlatform"}' > /dev/null
    $LAUNCHER files_fulltextsearch:configure '{"files_pdf":"1","files_office":"1"}' > /dev/null
    # Last, as it marks the setup as complete
    $LAUNCHER fulltextsearch_elasticsearch:configure '{"elastic_index":"my_index","analyzer_tokenizer":"standard"}' > /dev/null
fi

if $LAUNCHER fulltextsearch:test &> /dev/null; then
    bashio::log.info "Full Text Search works with the elasticsearch server $HOST"
    bashio::log.info "To index the existing files, run once: occ fulltextsearch:index"
else
    bashio::log.warning "Elasticsearch can't connect to $HOST. Please check the elasticsearch_server option"
fi
