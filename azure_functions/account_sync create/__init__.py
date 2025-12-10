import logging
import azure.functions as func

def main(mytimer: func.TimerRequest):
    logging.info("Account Sync Trigger Executed")
