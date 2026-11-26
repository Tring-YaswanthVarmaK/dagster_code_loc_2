from dagster import asset

@asset()
def code_loc_2_asset1():
    return "Hello from code_loc_2 asset1!"

@asset()
def code_loc_2_asset2():
    return "Hello from code_loc_2 asset2!"