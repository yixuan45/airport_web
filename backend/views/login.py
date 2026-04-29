# views/login.py
from flask import Blueprint, request, jsonify
import jwt
import datetime

# 引入配置和数据库工具
from config import SECRET_KEY
from db import get_db_connection

# 创建蓝图对象，命名为 'auth'，并统一加上 '/api' 前缀
login_bp = Blueprint('login', __name__, url_prefix='/api')

# ==========================
# 1. 登录接口
# ==========================
@login_bp.route('/login/', methods=['POST'])
def login():
    data = request.get_json()
    account = data.get('username')
    password = data.get('password')

    if not account or not password:
        return jsonify({'message': '请输入账号/手机号和密码'}), 400

    connection = get_db_connection()
    if not connection:
        return jsonify({'message': '数据库连接异常'}), 500

    try:
        with connection.cursor() as cursor:
            sql = """
                SELECT id, username, password, role, status 
                FROM ticket_user_management 
                WHERE username = %s OR phone = %s
            """
            cursor.execute(sql, (account, account))
            user = cursor.fetchone()

            if user:
                if user['status'] != 1:
                    return jsonify({'message': '该账号已被禁用，请联系管理员'}), 403

                if user['password'] == password: 
                    payload = {
                        'user_id': user['id'],
                        'username': user['username'],
                        'role': user['role'], 
                        'exp': datetime.datetime.utcnow() + datetime.timedelta(days=1)
                    }
                    token = jwt.encode(payload, SECRET_KEY, algorithm='HS256')

                    return jsonify({'message': '登录成功', 'token': token ,'role': user['role']}), 200
                else:
                    return jsonify({'message': '账号或密码错误'}), 401
            else:
                return jsonify({'message': '账号或密码错误'}), 401
    except Exception as e:
        print(f"登录发生错误: {e}")
        return jsonify({'message': '服务器内部错误'}), 500
    finally:
        if connection and connection.open:
            connection.close()
