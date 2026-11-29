variable "ingress_rules" {
    default = {
        ssh = {
            port = 22
            cidr_blocks = ["0.0.0.0/0"]
            decription = "Opening port 22 from all Ip for DB access"
        },
        mysql = {
            port = 3306
            cidr_blocks = ["0.0.0.0/0"]
            decription = "Opening port 3306 from all Ip for DB access"
        },
        http = {
            port = 80
            cidr_blocks = ["0.0.0.0/0"]
            decription = "Opening port 80 from all Ip for web access"
        },
        tcp = {
            port = 8081
            cidr_blocks = ["0.0.0.0/0"]
            decription = "Opening port 22 from all Ip for custom protocal access"
        },
    }
}