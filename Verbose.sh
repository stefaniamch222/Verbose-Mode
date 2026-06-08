-- Mode Verbose for BCON Products --

-- environment preparation
before starting the engine, it is necessary to authenticate as a dedicated user and load the required environment variable set.
switch to the dedicated user --

sudo su - <service_user_name>

-- access to the configuration directory: --
cd <configuration_include_path>

--loading environment variables:
execute the configuration script to initialize the operational context --

. ./<env_script_name>.bash

-- engine execution
once the environment is loaded, move to the binaries directory and run the start command with the required parameters
move to the binaries folder--

cd <engine_binaries_path>

--execution launch:
replace the parameters with those specific to your job--

./<executable_name>  -s <job_id> -a <account_id> -m <module_id> -d <reference_date> -p -c -k <param_key_1> -k <param_key_2> -k <param_key_3> -i <input_type> <final_action>

-- log retrieval
at the end of the execution, the generated logs are available in the dedicated output path. for a correct analysis in verbose mode, consult the files generated in the directory --

<base_data_path>//<session_id>///logs//<detail_1>/<detail_2>/_<detail_3>/<log_file_output>