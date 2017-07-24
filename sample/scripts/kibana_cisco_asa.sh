homedir="/opt/littlebeat"
install_dir="$homedir/install"
log="$install_dir/install.log" 
errlog="$install_dir/install.err"

curl -XPUT http://127.0.0.1:9200/.kibana/index-pattern/wazuh-alerts-* -d '{"title" : "wazuh-alerts-*",  "timeFieldName": "@timestamp"}' 1>>$log 2>>$errlog

curl -XPUT http://127.0.0.1:9200/.kibana/search/CISCO-common/ -d'{
      "title": "CISCO-common",
      "description": "",
      "hits": 0,
      "columns": [
        "event-code",
        "log_msg",
        "action",
        "src_ip",
        "dst_ip",
        "user",
        "geoip.country_code2",
        "geoip.city_name"
      ],
      "sort": [
        "@timestamp",
        "desc"
      ],
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"index\":\"cisco-asa-*\",\"query\":{\"query_string\":{\"analyze_wildcard\":true,\"query\":\"*\"}},\"filter\":[],\"highlight\":{\"pre_tags\":[\"@kibana-highlighted-field@\"],\"post_tags\":[\"@/kibana-highlighted-field@\"],\"fields\":{\"*\":{}},\"require_field_match\":false,\"fragment_size\":2147483647}}"
      }
}' 1>>$log 2>>$errlog

curl -XPUT http://127.0.0.1:9200/.kibana/search/CISCO-remote-access-users/ -d'{
      "title": "CISCO-remote-access-users",
      "description": "",
      "hits": 0,
      "columns": [
        "src_ip",
        "user",
        "geoip.city_name",
        "geoip.country_code2",
        "assigned_ip",
        "group"
      ],
      "sort": [
        "@timestamp",
        "desc"
      ],
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"index\":\"cisco-asa-*\",\"query\":{\"query_string\":{\"query\":\"event-code:\\\"Remconn address assigned\\\"\",\"analyze_wildcard\":true}},\"filter\":[],\"highlight\":{\"pre_tags\":[\"@kibana-highlighted-field@\"],\"post_tags\":[\"@/kibana-highlighted-field@\"],\"fields\":{\"*\":{}},\"require_field_match\":false,\"fragment_size\":2147483647}}"
      }
}' 1>>$log 2>>$errlog

curl -XPUT http://127.0.0.1:9200/.kibana/visualization/CISCO-events/ -d'{
      "title": "CISCO-events",
      "visState": "{\"title\":\"CISCO-events\",\"type\":\"table\",\"params\":{\"perPage\":10,\"showPartialRows\":false,\"showMeticsAtAllLevels\":false},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{}},{\"id\":\"2\",\"type\":\"terms\",\"schema\":\"bucket\",\"params\":{\"field\":\"event-code\",\"size\":100,\"order\":\"desc\",\"orderBy\":\"1\"}}],\"listeners\":{}}",
      "uiStateJSON": "{}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog
    
curl -XPUT http://127.0.0.1:9200/.kibana/visualization/Cisco-events-ty-time/ -d'{
      "title": "Cisco-events-ty-time",
      "visState": "{\"title\":\"Cisco-events-ty-time\",\"type\":\"histogram\",\"params\":{\"shareYAxis\":true,\"addTooltip\":false,\"addLegend\":true,\"scale\":\"linear\",\"mode\":\"stacked\",\"times\":[],\"addTimeMarker\":false,\"defaultYExtents\":false,\"setYExtents\":false,\"yAxis\":{}},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{}},{\"id\":\"2\",\"type\":\"date_histogram\",\"schema\":\"segment\",\"params\":{\"field\":\"@timestamp\",\"interval\":\"auto\",\"customInterval\":\"2h\",\"min_doc_count\":1,\"extended_bounds\":{}}}],\"listeners\":{}}",
      "uiStateJSON": "{\"vis\":{\"colors\":{\"Count\":\"#3F6833\"},\"legendOpen\":false}}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog
    
    curl -XPUT http://127.0.0.1:9200/.kibana/visualization/Cisco-count/ -d'{
      "title": "Cisco-count",
      "visState": "{\"title\":\"Cisco-count\",\"type\":\"metric\",\"params\":{\"handleNoResults\":true,\"fontSize\":\"40\"},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{\"customLabel\":\"кол-во\"}}],\"listeners\":{}}",
      "uiStateJSON": "{}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog
    
curl -XPUT http://127.0.0.1:9200/.kibana/visualization/Cisco-country/ -d'{
      "title": "Cisco-country",
      "visState": "{\"title\":\"New Visualization\",\"type\":\"table\",\"params\":{\"perPage\":10,\"showPartialRows\":false,\"showMeticsAtAllLevels\":false},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{\"customLabel\":\"кол-во\"}},{\"id\":\"2\",\"type\":\"terms\",\"schema\":\"bucket\",\"params\":{\"field\":\"geoip.country_name\",\"size\":200,\"order\":\"desc\",\"orderBy\":\"1\",\"customLabel\":\"Страна\"}},{\"id\":\"3\",\"type\":\"terms\",\"schema\":\"bucket\",\"params\":{\"field\":\"src_ip\",\"size\":5000,\"order\":\"desc\",\"orderBy\":\"1\",\"customLabel\":\"Адрес\"}}],\"listeners\":{}}",
      "uiStateJSON": "{}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog
    
curl -XPUT http://127.0.0.1:9200/.kibana/visualization/Cisco-events-ty-time/ -d'{
      "title": "Cisco-events-ty-time",
      "visState": "{\"title\":\"Cisco-events-ty-time\",\"type\":\"histogram\",\"params\":{\"shareYAxis\":true,\"addTooltip\":false,\"addLegend\":true,\"scale\":\"linear\",\"mode\":\"stacked\",\"times\":[],\"addTimeMarker\":false,\"defaultYExtents\":false,\"setYExtents\":false,\"yAxis\":{}},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{}},{\"id\":\"2\",\"type\":\"date_histogram\",\"schema\":\"segment\",\"params\":{\"field\":\"@timestamp\",\"interval\":\"auto\",\"customInterval\":\"2h\",\"min_doc_count\":1,\"extended_bounds\":{}}}],\"listeners\":{}}",
      "uiStateJSON": "{\"vis\":{\"colors\":{\"Count\":\"#3F6833\"},\"legendOpen\":false}}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog

  
curl -XPUT http://127.0.0.1:9200/.kibana/visualization/Cisco-ip/ -d'{
      "title": "Cisco-ip",
      "visState": "{\"title\":\"New Visualization\",\"type\":\"table\",\"params\":{\"perPage\":10,\"showPartialRows\":false,\"showMeticsAtAllLevels\":false},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{\"customLabel\":\"кол-во\"}},{\"id\":\"2\",\"type\":\"terms\",\"schema\":\"bucket\",\"params\":{\"field\":\"src_ip\",\"size\":5000,\"order\":\"desc\",\"orderBy\":\"1\",\"customLabel\":\"Адрес\"}}],\"listeners\":{}}",
      "uiStateJSON": "{}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog  

curl -XPUT http://127.0.0.1:9200/.kibana/visualization/Cisco-map/ -d'{
      "title": "Cisco-map",
      "visState": "{\"title\":\"New Visualization\",\"type\":\"tile_map\",\"params\":{\"mapType\":\"Scaled Circle Markers\",\"isDesaturated\":true,\"addTooltip\":true,\"heatMaxZoom\":16,\"heatMinOpacity\":0.1,\"heatRadius\":25,\"heatBlur\":15,\"heatNormalizeData\":true,\"wms\":{\"enabled\":false,\"url\":\"https://basemap.nationalmap.gov/arcgis/services/USGSTopo/MapServer/WMSServer\",\"options\":{\"version\":\"1.3.0\",\"layers\":\"0\",\"format\":\"image/png\",\"transparent\":true,\"attribution\":\"Maps provided by USGS\",\"styles\":\"\"}}},\"aggs\":[{\"id\":\"1\",\"type\":\"count\",\"schema\":\"metric\",\"params\":{}},{\"id\":\"2\",\"type\":\"geohash_grid\",\"schema\":\"segment\",\"params\":{\"field\":\"geoip.location\",\"autoPrecision\":true,\"precision\":2}}],\"listeners\":{}}",
      "uiStateJSON": "{}",
      "description": "",
      "savedSearchId": "CISCO-common",
      "version": 1,
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[]}"
      }
    }' 1>>$log 2>>$errlog

curl -XPUT http://127.0.0.1:9200/.kibana/dashboard/CISCO-common/ -d'{
      "title": "CISCO-common",
      "hits": 0,
      "description": "",
      "panelsJSON": "[{\"col\":1,\"id\":\"CISCO-events\",\"panelIndex\":1,\"row\":1,\"size_x\":3,\"size_y\":5,\"type\":\"visualization\"},{\"col\":1,\"columns\":[\"event-code\",\"log_msg\",\"action\",\"src_ip\",\"dst_ip\",\"user\",\"geoip.country_code2\",\"geoip.city_name\"],\"id\":\"CISCO-common\",\"panelIndex\":4,\"row\":11,\"size_x\":12,\"size_y\":4,\"sort\":[\"@timestamp\",\"desc\"],\"type\":\"search\"},{\"col\":4,\"id\":\"Cisco-events-ty-time\",\"panelIndex\":5,\"row\":3,\"size_x\":2,\"size_y\":3,\"type\":\"visualization\"},{\"col\":6,\"columns\":[\"src_ip\",\"user\",\"geoip.city_name\",\"geoip.country_code2\",\"assigned_ip\",\"group\"],\"id\":\"CISCO-remote-access-users\",\"panelIndex\":6,\"row\":1,\"size_x\":7,\"size_y\":5,\"sort\":[\"@timestamp\",\"desc\"],\"type\":\"search\"},{\"id\":\"Cisco-count\",\"type\":\"visualization\",\"panelIndex\":7,\"size_x\":2,\"size_y\":2,\"col\":4,\"row\":1},{\"id\":\"Cisco-ip\",\"type\":\"visualization\",\"panelIndex\":8,\"size_x\":2,\"size_y\":5,\"col\":1,\"row\":6},{\"id\":\"Cisco-country\",\"type\":\"visualization\",\"panelIndex\":9,\"size_x\":3,\"size_y\":5,\"col\":3,\"row\":6},{\"id\":\"Cisco-map\",\"type\":\"visualization\",\"panelIndex\":10,\"size_x\":7,\"size_y\":5,\"col\":6,\"row\":6}]",
      "optionsJSON": "{\"darkTheme\":false}",
      "uiStateJSON": "{\"P-1\":{\"vis\":{\"params\":{\"sort\":{\"columnIndex\":null,\"direction\":null}}}},\"P-5\":{\"vis\":{\"legendOpen\":false}}}",
      "version": 1,
      "timeRestore": true,
      "timeTo": "now/d",
      "timeFrom": "now/d",
      "kibanaSavedObjectMeta": {
        "searchSourceJSON": "{\"filter\":[{\"query\":{\"query_string\":{\"analyze_wildcard\":true,\"query\":\"*\"}}}]}"
      }
    }' 1>>$log 2>>$errlog