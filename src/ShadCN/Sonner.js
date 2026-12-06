import { Toaster, toast } from "sonner"

export const toaster = Toaster

export const toastImpl = (message) => { toast(message) }
