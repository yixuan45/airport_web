# main.py
from flask import Flask
from flask_cors import CORS

# 从我们新建的 views/auth.py 中导入蓝图
from views.login import login_bp
from views.register import register_bp

app = Flask(__name__)

# 允许跨域
CORS(app) 

# 注册蓝图
# 因为 login_bp 已经设置了 url_prefix='/api'
# 所以这里注册后，自动拥有的完整路径是 /api/login/ 和 /api/register/
app.register_blueprint(login_bp)
app.register_blueprint(register_bp)

if __name__ == '__main__':
    # 启动服务
    app.run(host='0.0.0.0', port=8000, debug=True)