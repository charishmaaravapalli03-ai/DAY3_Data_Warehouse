import logging
import azure.functions as func

def main(mytimer: func.TimerRequest):
    logging.info("Customer Sync Trigger Executed")
