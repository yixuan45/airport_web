from flask import Blueprint, request, jsonify
from db import get_db_connection
import pymysql

# 如果是在原有的 auth.py 中，此行不需要重复写
register_bp = Blueprint('register', __name__, url_prefix='/api')

# ==========================
# 2. 注册接口
# ==========================
@register_bp.route('/register/', methods=['POST'])
def register():
    data = request.get_json()
    username = data.get('username')
    phone = data.get('phone')
    password = data.get('password')
    # 获取前端传来的角色，默认设为 4 (普通用户)
    role = data.get('role', 4)

    # 1. 基础字段校验
    if not username or not phone or not password:
        return jsonify({'message': '请完整填写注册信息'}), 400

    # 校验角色字段是否合法：根据数据库说明，1 为管理员，4 为普通用户
    if role not in [1, 4]:
        return jsonify({'message': '非法的注册角色'}), 400

    connection = get_db_connection()
    if not connection:
        return jsonify({'message': '数据库连接异常'}), 500

    try:
        with connection.cursor() as cursor:
            # 2. 检查用户名或手机号是否已被注册
            check_sql = "SELECT id FROM ticket_user_management WHERE username = %s OR phone = %s"
            cursor.execute(check_sql, (username, phone))
            if cursor.fetchone():
                return jsonify({'message': '该用户名或手机号已被注册'}), 409

            # 3. 写入数据库 (状态 1:正常)
            # 使用动态参数 %s 插入 role
            insert_sql = """
                INSERT INTO ticket_user_management (username, phone, password, role, status)
                VALUES (%s, %s, %s, %s, 1)
            """
            cursor.execute(insert_sql, (username, phone, password, role))
            
            # 4. 提交事务，确保数据落盘
            connection.commit() 
            
            return jsonify({'message': '注册成功'}), 201

    except Exception as e:
        print(f"注册发生错误: {e}")
        # 发生异常时回滚，防止产生脏数据
        if connection:
            connection.rollback() 
        return jsonify({'message': '服务器内部错误'}), 500
        
    finally:
        if connection and connection.open:
            connection.close()