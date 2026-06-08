Verbose Mode Execution Guide
This documentation outlines the standard procedure for executing BCON products in Verbose Mode within a Linux environment. The Verbose Mode is essential for advanced monitoring, debugging, and detailed analysis of batch processes within the core banking system.

1. Environment Preparation
Before starting the engine, it is necessary to authenticate as the dedicated service user and load the required environment variables to ensure the operational context is correctly initialized.

Authenticate as Service User

sudo su - <service_user_name>

Access Configuration Directory

cd <configuration_include_path>

Initialize Environment Variables
Execute the configuration script:

. ./<env_script_name>.bash

2. Engine Execution
Once the environment is properly loaded, move to the binaries directory to initiate the process with the required parameters.

Navigate to Binaries

cd <engine_binaries_path>

Launch Command
Replace the placeholders with the parameters specific to your job:

./<executable_name> -s <job_id> \
  -a <account_id> \
  -m <module_id> \
  -d <reference_date> \
  -p -c \
  -k <param_key_1> -k <param_key_2> -k <param_key_3> \
  -i <input_type> <final_action>
  
  Log Retrieval
After execution, the generated logs are available in the dedicated output path. For accurate analysis in Verbose Mode, consult the files generated in the following directory:

<base_data_path>/<session_id>/logs/<detail_1>/<detail_2>/_<detail_3>/<log_file_output>

Note: If you encounter critical execution errors, check the same log directory for any .err or .stacktrace files to assist in the troubleshooting process.

Parameter Reference

Parameter,Description
-s,Session Job ID
-a,Reference Account ID
-m,BCON Module ID
-d,Reference Date (YYYYMMDD)
-k,Configuration Keys
-i,Input Type