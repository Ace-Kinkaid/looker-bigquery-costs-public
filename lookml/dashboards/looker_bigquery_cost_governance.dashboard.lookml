- dashboard: looker_bigquery_cost_governance
  title: "Looker & BigQuery Cost Governance"
  layout: newspaper
  preferred_viewer: dashboards-next
  description: "Comprehensive BigQuery scan cost attribution, user showback, group/role chargeback, content optimization, and PDT governance. Reflects a rolling 90-day lookback window from BigQuery INFORMATION_SCHEMA (refreshed daily at 6:00 AM ET)."

  tabs:
    - name: executive_overview
      label: "Executive Overview"
    - name: user_chargeback
      label: "User & Group Details"
    - name: content_optimizer
      label: "Content & Query Details"
    - name: pdt_shared_infra
      label: "PDTs and Schedules"

  filters:
    - name: query_timeframe
      title: "Query Timeframe"
      type: field_filter
      default_value: "30 day"
      allow_multiple_values: true
      required: false
      ui_config:
        type: relative_timeframes
        display: inline
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: bigquery_looker_jobs.query_time_date

    - name: project_id
      title: "GCP Project ID"
      type: field_filter
      default_value: "my-awesome-gcp-project"
      allow_multiple_values: false
      required: true
      ui_config:
        type: advanced
        display: popover
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: bigquery_looker_jobs.selected_project

    - name: cost_center
      title: "Workload Category"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: bigquery_looker_jobs.cost_center

    - name: looker_user
      title: "Looker User"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: bigquery_looker_jobs.looker_user_name

    - name: user_group
      title: "Looker Group"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: looker_users_groups_roles.group_name

    - name: user_role
      title: "Looker Role"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: looker_users_groups_roles.role_name

    - name: cost_per_tb
      title: "Rate ($/TB)"
      type: field_filter
      default_value: "6.25"
      allow_multiple_values: false
      required: false
      ui_config:
        type: advanced
        display: popover
      model: bq_cost_attribution
      explore: looker_cost_analytics
      field: bigquery_looker_jobs.cost_per_tb_rate

  elements:
    # -------------------------------------------------------------
    # TAB 1: EXECUTIVE OVERVIEW
    # -------------------------------------------------------------
    - name: tab1_header_banner
      tab_name: executive_overview
      type: text
      title_text: "Executive Spend Overview & Velocity"
      subtitle_text: "Monitor enterprise BigQuery scan volume, gross and net spend, cache efficiency, and high-level cost attribution across business domains, shared infrastructure, and conversational AI."
      body_text: ""
      row: 0
      col: 0
      width: 24
      height: 2

    - name: kpi_total_gross_cost
      tab_name: executive_overview
      title: "Total Gross Spend"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.total_cost]
      custom_color: "#1A73E8"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 0
      width: 5
      height: 3

    - name: kpi_net_cost_free_tier
      tab_name: executive_overview
      title: "Net Spend (w/ Free Tier Credit)"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.net_cost_with_free_tier]
      custom_color: "#188038"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 5
      width: 5
      height: 3

    - name: kpi_total_tb_billed
      tab_name: executive_overview
      title: "Total Terabytes Billed"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.total_terabytes_billed]
      custom_color: "#F9AB00"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 10
      width: 4
      height: 3

    - name: kpi_cache_hit_rate
      tab_name: executive_overview
      title: "Cache Hit Rate"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.cache_hit_rate]
      custom_color: "#34A853"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 14
      width: 5
      height: 3

    - name: kpi_active_users
      tab_name: executive_overview
      title: "Active Querying Users"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.active_users_count]
      custom_color: "#9334E6"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
      row: 2
      col: 19
      width: 5
      height: 3

    - name: tab1_section1_desc
      tab_name: executive_overview
      type: text
      title_text: "Spend Velocity & Workload Distribution"
      subtitle_text: "Analyze daily query spend against query volume (dual axes) and view cost allocation across Business Teams, Shared PDTs, Conversational Analytics, and Direct BigQuery."
      body_text: ""
      row: 5
      col: 0
      width: 24
      height: 2

    - name: daily_spend_trend_chart
      tab_name: executive_overview
      title: "Daily BigQuery Spend ($) & Query Volume Trend"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_line
      fields: [
        bigquery_looker_jobs.query_time_date,
        bigquery_looker_jobs.total_cost,
        bigquery_looker_jobs.query_count
      ]
      sorts: [bigquery_looker_jobs.query_time_date asc]
      limit: 500
      series_types:
        bigquery_looker_jobs.total_cost: column
        bigquery_looker_jobs.query_count: line
      y_axes:
        - orientation: left
          label: "Daily Gross Cost ($)"
          showLabels: true
          showValues: true
          unpinAxis: false
          series:
            - id: bigquery_looker_jobs.total_cost
              name: Total Gross Cost ($)
              axisId: bigquery_looker_jobs.total_cost
        - orientation: right
          label: "Query Count"
          showLabels: true
          showValues: true
          unpinAxis: false
          series:
            - id: bigquery_looker_jobs.query_count
              name: Total Queries
              axisId: bigquery_looker_jobs.query_count
      series_colors:
        bigquery_looker_jobs.total_cost: "#4285F4"
        bigquery_looker_jobs.query_count: "#EA4335"
      show_view_names: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 7
      col: 0
      width: 14
      height: 8

    - name: cost_center_donut
      tab_name: executive_overview
      title: "BigQuery Spend by Workload Category"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_pie
      fields: [bigquery_looker_jobs.cost_center, bigquery_looker_jobs.total_cost]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 10
      inner_radius: 50
      series_colors:
        "Business Teams": "#1A73E8"
        "Looker PDTs": "#34A853"
        "Conversational Analytics": "#9334E6"
        "Looker System": "#FBBC04"
        "Non-Looker / Direct BigQuery": "#EA4335"
      show_view_names: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 7
      col: 14
      width: 10
      height: 8

    - name: tab1_section2_desc
      tab_name: executive_overview
      type: text
      title_text: "Top Cost Drivers"
      subtitle_text: "Identify the highest-spend content assets (dashboards, looks, explores, PDTs) and the top query actors driving BigQuery consumption."
      body_text: ""
      row: 15
      col: 0
      width: 24
      height: 2

    - name: top_expensive_content_table
      tab_name: executive_overview
      title: "Top 5 Most Expensive Dashboards & Content"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.content_name,
        bigquery_looker_jobs.query_source,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.total_terabytes_billed,
        bigquery_looker_jobs.total_cost,
        bigquery_looker_jobs.cache_hit_rate
      ]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 5
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.total_terabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
        bigquery_looker_jobs.cache_hit_rate:
          is_active: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 17
      col: 0
      width: 24
      height: 4

    - name: top_expensive_users_table
      tab_name: executive_overview
      title: "Top 5 Most Expensive Query Actors"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.looker_user_name,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.total_terabytes_billed,
        bigquery_looker_jobs.total_cost
      ]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 5
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.total_terabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 21
      col: 0
      width: 24
      height: 4

    # -------------------------------------------------------------
    # TAB 2: USER & GROUP DETAILS
    # -------------------------------------------------------------
    - name: tab2_header_banner
      tab_name: user_chargeback
      type: text
      title_text: "Actor and Group Spend Attribution"
      subtitle_text: "Granular showback attribution across Looker User Groups, individual query actors, Looker system queries and direct BigQuery queries."
      body_text: ""
      row: 0
      col: 0
      width: 24
      height: 2

    - name: tab2_section1_desc
      tab_name: user_chargeback
      type: text
      title_text: "Group & Query Actor Spend Analysis"
      subtitle_text: "Compare overall group consumption and drill into individual query actors and average cost per query."
      body_text: ""
      row: 2
      col: 0
      width: 24
      height: 2

    - name: department_spend_breakdown
      tab_name: user_chargeback
      title: "Spend by Looker User Group"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_column
      fields: [looker_users_groups_roles.group_name, bigquery_looker_jobs.total_cost]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 15
      series_colors:
        bigquery_looker_jobs.total_cost: "#1A73E8"
      show_view_names: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 4
      col: 0
      width: 12
      height: 8

    - name: user_spend_breakdown
      tab_name: user_chargeback
      title: "Top Query Actors by Spend"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.looker_user_name,
        bigquery_looker_jobs.looker_user_email,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.total_terabytes_billed,
        bigquery_looker_jobs.total_cost,
        bigquery_looker_jobs.average_cost_per_query
      ]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 25
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.total_terabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
        bigquery_looker_jobs.average_cost_per_query:
          is_active: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 4
      col: 12
      width: 12
      height: 8

    - name: tab2_section2_desc
      tab_name: user_chargeback
      type: text
      title_text: "Query Actor Behavior & Source Distribution"
      subtitle_text: "Understand how each query actor queries BigQuery—whether through dashboards, ad-hoc explores, SQL Runner, conversational AI, or scheduled reports."
      body_text: ""
      row: 12
      col: 0
      width: 24
      height: 2

    - name: user_query_type_matrix
      tab_name: user_chargeback
      title: "Query Source Distribution by Actor"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_bar
      fields: [
        bigquery_looker_jobs.looker_user_name,
        bigquery_looker_jobs.query_source,
        bigquery_looker_jobs.total_cost
      ]
      pivots: [bigquery_looker_jobs.query_source]
      filters:
        bigquery_looker_jobs.is_looker_query: "yes"
        bigquery_looker_jobs.cost_center: "-Non-Looker / Direct BigQuery"
        bigquery_looker_jobs.looker_user_name: "-Direct BQ,-Direct BQ Console,-EMPTY"
      sorts: [bigquery_looker_jobs.total_cost desc 0]
      limit: 15
      stacking: normal
      show_view_names: false
      color_application:
        collection_id: google
        custom:
          id: custom_google_actor_palette
          label: Google Colors
          type: discrete
          colors:
            - "#9334E6"
            - "#1A73E8"
            - "#FBBC04"
            - "#34A853"
            - "#FF6D00"
            - "#EA4335"
            - "#7B1FA2"
            - "#5F6368"
      advanced_vis_config: |
        {
          "colors": [
            "#9334E6",
            "#1A73E8",
            "#FBBC04",
            "#34A853",
            "#FF6D00",
            "#EA4335",
            "#7B1FA2",
            "#5F6368"
          ]
        }
      series_colors:
        "Conversational Analytics": "#9334E6"
        "Conversational Analytics - bigquery_looker_jobs.total_cost": "#9334E6"
        "Conversational Analytics - Total Gross Cost ($)": "#9334E6"
        "Conversational Analytics - Total Gross Cost": "#9334E6"
        "Conversational Analytics - total_cost": "#9334E6"
        "bigquery_looker_jobs.total_cost - Conversational Analytics": "#9334E6"
        "Total Gross Cost ($) - Conversational Analytics": "#9334E6"
        "Total Gross Cost - Conversational Analytics": "#9334E6"
        "total_cost - Conversational Analytics": "#9334E6"
        "conversational_analytics": "#9334E6"
        "conversational_analytics - bigquery_looker_jobs.total_cost": "#9334E6"
        "conversational_analytics - total_cost": "#9334E6"
        "bigquery_looker_jobs.total_cost - conversational_analytics": "#9334E6"
        "Dashboard": "#1A73E8"
        "Dashboard - bigquery_looker_jobs.total_cost": "#1A73E8"
        "Dashboard - Total Gross Cost ($)": "#1A73E8"
        "Dashboard - Total Gross Cost": "#1A73E8"
        "Dashboard - total_cost": "#1A73E8"
        "bigquery_looker_jobs.total_cost - Dashboard": "#1A73E8"
        "Total Gross Cost ($) - Dashboard": "#1A73E8"
        "Total Gross Cost - Dashboard": "#1A73E8"
        "total_cost - Dashboard": "#1A73E8"
        "dashboard": "#1A73E8"
        "dashboard - bigquery_looker_jobs.total_cost": "#1A73E8"
        "Explore adhoc": "#FBBC04"
        "Explore adhoc - bigquery_looker_jobs.total_cost": "#FBBC04"
        "Explore adhoc - Total Gross Cost ($)": "#FBBC04"
        "Explore adhoc - Total Gross Cost": "#FBBC04"
        "Explore adhoc - total_cost": "#FBBC04"
        "bigquery_looker_jobs.total_cost - Explore adhoc": "#FBBC04"
        "Total Gross Cost ($) - Explore adhoc": "#FBBC04"
        "Total Gross Cost - Explore adhoc": "#FBBC04"
        "total_cost - Explore adhoc": "#FBBC04"
        "explore_adhoc": "#FBBC04"
        "explore_adhoc - bigquery_looker_jobs.total_cost": "#FBBC04"
        "PDT Build": "#34A853"
        "PDT Build - bigquery_looker_jobs.total_cost": "#34A853"
        "PDT Build - Total Gross Cost ($)": "#34A853"
        "PDT Build - Total Gross Cost": "#34A853"
        "PDT Build - total_cost": "#34A853"
        "bigquery_looker_jobs.total_cost - PDT Build": "#34A853"
        "Total Gross Cost ($) - PDT Build": "#34A853"
        "Total Gross Cost - PDT Build": "#34A853"
        "total_cost - PDT Build": "#34A853"
        "pdt_build": "#34A853"
        "pdt_build - bigquery_looker_jobs.total_cost": "#34A853"
        "Scheduled Task": "#FF6D00"
        "Scheduled Task - bigquery_looker_jobs.total_cost": "#FF6D00"
        "Scheduled Task - Total Gross Cost ($)": "#FF6D00"
        "Scheduled Task - Total Gross Cost": "#FF6D00"
        "Scheduled Task - total_cost": "#FF6D00"
        "bigquery_looker_jobs.total_cost - Scheduled Task": "#FF6D00"
        "Total Gross Cost ($) - Scheduled Task": "#FF6D00"
        "Total Gross Cost - Scheduled Task": "#FF6D00"
        "total_cost - Scheduled Task": "#FF6D00"
        "scheduled_task": "#FF6D00"
        "scheduled_task - bigquery_looker_jobs.total_cost": "#FF6D00"
        "Looker System": "#5F6368"
        "Looker System - bigquery_looker_jobs.total_cost": "#5F6368"
        "Looker System - Total Gross Cost ($)": "#5F6368"
        "Looker System - Total Gross Cost": "#5F6368"
        "Looker System - total_cost": "#5F6368"
        "bigquery_looker_jobs.total_cost - Looker System": "#5F6368"
        "Total Gross Cost ($) - Looker System": "#5F6368"
        "Total Gross Cost - Looker System": "#5F6368"
        "total_cost - Looker System": "#5F6368"
        "looker_system": "#5F6368"
        "looker_system - bigquery_looker_jobs.total_cost": "#5F6368"
        "Direct BQ": "#EA4335"
        "Direct BQ - bigquery_looker_jobs.total_cost": "#EA4335"
        "Direct BQ - Total Gross Cost ($)": "#EA4335"
        "Direct BQ - Total Gross Cost": "#EA4335"
        "Direct BQ - total_cost": "#EA4335"
        "bigquery_looker_jobs.total_cost - Direct BQ": "#EA4335"
        "Total Gross Cost ($) - Direct BQ": "#EA4335"
        "Total Gross Cost - Direct BQ": "#EA4335"
        "total_cost - Direct BQ": "#EA4335"
        "direct_bigquery": "#EA4335"
        "direct_bigquery - bigquery_looker_jobs.total_cost": "#EA4335"
        "Alert": "#C5221F"
        "Alert - bigquery_looker_jobs.total_cost": "#C5221F"
        "Alert - Total Gross Cost ($)": "#C5221F"
        "alert": "#C5221F"
        "alert - bigquery_looker_jobs.total_cost": "#C5221F"
        "Look": "#7B1FA2"
        "Look - bigquery_looker_jobs.total_cost": "#7B1FA2"
        "Look - Total Gross Cost ($)": "#7B1FA2"
        "look": "#7B1FA2"
        "look - bigquery_looker_jobs.total_cost": "#7B1FA2"
        "SQL Runner": "#5F6368"
        "SQL Runner - bigquery_looker_jobs.total_cost": "#5F6368"
        "SQL Runner - Total Gross Cost ($)": "#5F6368"
        "sql_runner": "#5F6368"
        "sql_runner - bigquery_looker_jobs.total_cost": "#5F6368"
        "API": "#7B1FA2"
        "API - bigquery_looker_jobs.total_cost": "#7B1FA2"
        "API - Total Gross Cost ($)": "#7B1FA2"
        "api": "#7B1FA2"
        "api - bigquery_looker_jobs.total_cost": "#7B1FA2"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 14
      col: 0
      width: 24
      height: 8

    # -------------------------------------------------------------
    # TAB 3: CONTENT & QUERY DETAILS
    # -------------------------------------------------------------
    - name: tab3_header_banner
      tab_name: content_optimizer
      type: text
      title_text: "Content, Explore & Query Analysis"
      subtitle_text: "Identify optimization opportunities, expensive queries, heavy dashboards with low cache hit rates, and high-cost data models."
      body_text: ""
      row: 0
      col: 0
      width: 24
      height: 2

    - name: dashboard_spend_leaderboard
      tab_name: content_optimizer
      title: "Most Expensive Dashboards"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.dashboard_title,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.cache_hit_rate,
        bigquery_looker_jobs.total_terabytes_billed,
        bigquery_looker_jobs.total_cost,
        bigquery_looker_jobs.average_cost_per_query
      ]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 20
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.cache_hit_rate:
          is_active: false
        bigquery_looker_jobs.total_terabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
        bigquery_looker_jobs.average_cost_per_query:
          is_active: false
      filters:
        bigquery_looker_jobs.dashboard_title: "-Ad-hoc / Non-Dashboard,-EMPTY"
        bigquery_looker_jobs.query_source: "Dashboard"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 0
      width: 24
      height: 8

    - name: expensive_explores_table
      tab_name: content_optimizer
      title: "Most Expensive Explores & Models"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.model_name,
        bigquery_looker_jobs.explore_name,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.total_terabytes_billed,
        bigquery_looker_jobs.total_cost,
        bigquery_looker_jobs.cache_hit_rate
      ]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 20
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.total_terabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
        bigquery_looker_jobs.cache_hit_rate:
          is_active: false
      filters:
        bigquery_looker_jobs.query_source: "Dashboard,Look,Explore adhoc,Conversational Analytics"
        bigquery_looker_jobs.model_name: "-Looker Platform System,-Direct BigQuery Console,-External Data Pipeline,-Looker PDT Pipeline,-PDT: %,-EMPTY"
        bigquery_looker_jobs.explore_name: "-Connection Heartbeat & Metadata,-Ad-hoc / Direct SQL,-SQL Runner Ad-hoc SQL,-PDT Scratch Table Build,-EMPTY"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 10
      col: 0
      width: 24
      height: 8

    - name: runaway_queries_inspector
      tab_name: content_optimizer
      title: "Top 10 Most Expensive Queries"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.job_id,
        bigquery_looker_jobs.project_id,
        bigquery_looker_jobs.looker_user_name,
        bigquery_looker_jobs.content_name,
        bigquery_looker_jobs.query_time_time,
        bigquery_looker_jobs.runtime_seconds,
        bigquery_looker_jobs.total_gigabytes_billed,
        bigquery_looker_jobs.total_cost
      ]
      hidden_fields: [bigquery_looker_jobs.project_id]
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 10
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.runtime_seconds:
          is_active: false
        bigquery_looker_jobs.total_gigabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        looker_user: bigquery_looker_jobs.looker_user_name
        user_group: looker_users_groups_roles.group_name
        user_role: looker_users_groups_roles.role_name
        cost_center: bigquery_looker_jobs.cost_center
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 18
      col: 0
      width: 24
      height: 7

    # -------------------------------------------------------------
    # TAB 4: PDTS AND SCHEDULES
    # -------------------------------------------------------------
    - name: tab4_header_banner
      tab_name: pdt_shared_infra
      type: text
      title_text: "Persistent Derived Tables (PDT) & Shared Infrastructure"
      subtitle_text: "Monitor background PDT build costs, regenerator schedules, long-running scratch builds, automated alerts, and scheduled report deliveries."
      body_text: ""
      row: 0
      col: 0
      width: 24
      height: 2

    - name: kpi_pdt_spend
      tab_name: pdt_shared_infra
      title: "Total Shared PDT Spend"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.total_cost]
      custom_color: "#4285F4"
      filters:
        bigquery_looker_jobs.query_source: "PDT Build"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 0
      width: 8
      height: 3

    - name: kpi_pdt_rebuild_count
      tab_name: pdt_shared_infra
      title: "Total PDT Rebuilds"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.query_count]
      custom_color: "#FBBC04"
      filters:
        bigquery_looker_jobs.query_source: "PDT Build"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
      row: 2
      col: 8
      width: 8
      height: 3

    - name: kpi_pdt_tb_billed
      tab_name: pdt_shared_infra
      title: "PDT Terabytes Billed"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: single_value
      fields: [bigquery_looker_jobs.total_terabytes_billed]
      custom_color: "#34A853"
      filters:
        bigquery_looker_jobs.query_source: "PDT Build"
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 2
      col: 16
      width: 8
      height: 3

    - name: tab4_section1_desc
      tab_name: pdt_shared_infra
      type: text
      title_text: "Daily PDT Build Cadence & High-Cost Table Analysis"
      subtitle_text: "Track daily rebuild spend and identify the most expensive persistent derived tables by gigabytes scanned and execution runtime."
      body_text: ""
      row: 5
      col: 0
      width: 24
      height: 2

    - name: daily_pdt_spend_trend
      tab_name: pdt_shared_infra
      title: "Daily PDT Rebuild Spend Trend"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_column
      fields: [bigquery_looker_jobs.query_time_date, bigquery_looker_jobs.total_cost]
      filters:
        bigquery_looker_jobs.query_source: "PDT Build"
      sorts: [bigquery_looker_jobs.query_time_date desc]
      limit: 100
      series_colors:
        bigquery_looker_jobs.total_cost: "#4285F4"
      show_view_names: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 7
      col: 0
      width: 12
      height: 8

    - name: most_expensive_pdts_table
      tab_name: pdt_shared_infra
      title: "Top Most Expensive & Active PDTs"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.pdt_name,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.total_gigabytes_billed,
        bigquery_looker_jobs.total_cost,
        bigquery_looker_jobs.avg_runtime_seconds
      ]
      filters:
        bigquery_looker_jobs.query_source: "PDT Build"
      sorts: [bigquery_looker_jobs.total_cost desc]
      limit: 25
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.total_gigabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
        bigquery_looker_jobs.avg_runtime_seconds:
          is_active: false
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 7
      col: 12
      width: 12
      height: 8

    - name: tab4_section2_desc
      tab_name: pdt_shared_infra
      type: text
      title_text: "Automated Background Tasks & Scheduled Deliveries"
      subtitle_text: "Audit spend from scheduled email/webhook deliveries, rendering jobs, and threshold-based alerts running in the background."
      body_text: ""
      row: 15
      col: 0
      width: 24
      height: 2

    - name: scheduled_and_alert_spend
      tab_name: pdt_shared_infra
      title: "Background Schedules & Alerts Cost"
      model: bq_cost_attribution
      explore: looker_cost_analytics
      type: looker_grid
      fields: [
        bigquery_looker_jobs.query_source,
        bigquery_looker_jobs.looker_user_name,
        bigquery_looker_jobs.query_count,
        bigquery_looker_jobs.total_terabytes_billed,
        bigquery_looker_jobs.total_cost
      ]
      filters:
        bigquery_looker_jobs.query_source: "Scheduled Task,Alert"
      sorts: [bigquery_looker_jobs.total_cost desc]
      show_view_names: false
      show_row_numbers: true
      series_cell_visualizations:
        bigquery_looker_jobs.query_count:
          is_active: false
        bigquery_looker_jobs.total_terabytes_billed:
          is_active: false
        bigquery_looker_jobs.total_cost:
          is_active: false
      limit: 25
      listen:
        query_timeframe: bigquery_looker_jobs.query_time_date
        project_id: bigquery_looker_jobs.selected_project
        cost_per_tb: bigquery_looker_jobs.cost_per_tb_rate
      row: 17
      col: 0
      width: 24
      height: 8
