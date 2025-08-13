<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>

<head>
    <meta charset="UTF-8">
    <title>普通用户页面</title>
    <style>
        /* 整体布局 */
        body {
            display: flex;
            flex-direction: column; /* 改为垂直布局，方便添加标题栏 */
            margin: 0;
            padding: 0;
        }

        /* 标题栏样式 */
        .header {
            background-color: black;
            color: white;
            padding: 10px;
            padding-left: 32px; /* 增加左侧内边距，让文本右移，可按需调整数值 */
            text-align: left;
            width: 100%;
            position: fixed;
            top: 0;
            z-index: 100;
            font-size: 32px; /* 添加此属性，可按需调整字体大小数值，单位px也可换为em等 */
        }

        /* 侧边栏样式 */
        .sidebar {
            width: 200px;
            background-color: #2c3e50; /* 修改为深蓝色 */
            color: white;
            height: 100vh;
            overflow-y: auto;
            position: fixed;
            left: 0;
            top: 50px;
        }

        .sidebar ul {
            list-style-type: none;
            padding: 0;
        }

        .sidebar li {
            padding: 10px;
            cursor: pointer;
            position: relative;
        }

        .sidebar li::before {
            content: "";
            position: absolute;
            left: 0;
            top: 0;
            width: 5px; /* 竖条宽度 */
            height: 100%;
            background-color: #4a5c6e; /* 竖条颜色，与图中浅色一致 */
            opacity: 0; /* 初始隐藏 */
            transition: opacity 0.2s ease-in-out; /* 过渡效果 */
        }

        .sidebar li:hover::before {
            opacity: 1; /* 鼠标悬停时显示 */
        }

        .sidebar li.active {
            background-color: #4a5c6e; /* 选中后颜色改为浅色竖条颜色 */
        }

        .sidebar li.active::before {
            opacity: 1; /* 选中时竖条也显示 */
        }

        /* 内容区域样式 */
        .content {
            margin-left: 200px;
            margin-top: 40px;
            flex: 1;
            padding: 10px;
            background-color: #ffffff;
        }

        /* 不同内容区域的样式 */
        .section {
            display: none;
        }

        .section.active {
            display: block;
        }
    </style>
</head>

<body>
<!-- 添加标题栏 -->
<div class="header">
    <span>图书信息管理系统---普通用户页面</span>
</div>
<div class="sidebar">
    <ul>
        <li class="active" onclick="selectItem(this, 'home')">首页</li>
        <li onclick="selectItem(this, 'bookCategory')">图书分类信息</li>
        <li onclick="selectItem(this, 'bookBasicInfo')">图书基础信息</li>
        <li onclick="selectItem(this, 'newBookInfo')">新书信息</li>
        <li onclick="selectItem(this, 'libraryInfo')">书库信息</li>
        <li onclick="selectItem(this, 'bookInventoryInfo')">图书库存信息</li>
        <li onclick="selectItem(this, 'borrowBookOperation')">借书操作</li>
        <li onclick="selectItem(this, 'userBorrowRecord')">我的借阅记录</li>
        <li onclick="selectItem(this, 'personalInfo')">个人信息</li>
        <li onclick="showLogoutConfirm()">退出登录</li>
    </ul>
</div>
<div class="content">
    <!-- 首页内容区域 -->
    <div id="home" class="section active">
        <jsp:include page="welcome2.jsp"></jsp:include>
    </div>
    <!-- 图书分类信息内容区域 -->
    <div id="bookCategory" class="section">
        <jsp:include page="userbookCategory.jsp"></jsp:include>
    </div>
    <!-- 图书基础信息内容区域 -->
    <div id="bookBasicInfo" class="section">
        <jsp:include page="userbook.jsp"></jsp:include>
    </div>
    <!-- 新书信息内容区域 -->
    <div id="newBookInfo" class="section">
        <jsp:include page="usernewBook.jsp"></jsp:include>
    </div>
    <!-- 书库信息内容区域 -->
    <div id="libraryInfo" class="section">
        <jsp:include page="userlibrary.jsp"></jsp:include>
    </div>
    <!-- 图书库存信息内容区域 -->
    <div id="bookInventoryInfo" class="section">
        <jsp:include page="userbookInventory.jsp"></jsp:include>
    </div>
    <!-- 借书操作信息内容区域 -->
    <div id="borrowBookOperation" class="section">
        <jsp:include page="borrowBookOperation.jsp"></jsp:include>
    </div>
    <!-- 借阅记录信息内容区域 -->
    <div id="userBorrowRecord" class="section">
        <jsp:include page="userBorrowRecord.jsp"></jsp:include>
    </div>
    <!-- 个人信息内容区域 -->
    <div id="personalInfo" class="section">
        <jsp:include page="personal_info2.jsp"></jsp:include>
    </div>
</div>
<script>
    function selectItem(element, sectionId) {
        // 移除所有li的active类
        var listItems = document.querySelectorAll('.sidebar li');
        listItems.forEach(function (item) {
            item.classList.remove('active');
        });
        // 给当前点击的li添加active类
        element.classList.add('active');

        // 隐藏所有内容区域
        var sections = document.querySelectorAll('.section');
        sections.forEach(function (section) {
            section.classList.remove('active');
        });

        // 显示对应内容区域
        document.getElementById(sectionId).classList.add('active');
    }

    function showLogoutConfirm() {
        var confirmDiv = document.createElement('div');
        confirmDiv.style.position = 'fixed';
        confirmDiv.style.top = '50%';
        confirmDiv.style.left = '50%';
        confirmDiv.style.transform = 'translate(-50%, -50%)';
        confirmDiv.style.backgroundColor = 'white';
        confirmDiv.style.padding = '20px';
        confirmDiv.style.boxShadow = '0 0 10px rgba(0, 0, 0, 0.3)';
        confirmDiv.style.zIndex = 1000;

        var message = document.createElement('p');
        message.textContent = '是否退出登录？';

        var confirmButton = document.createElement('button');
        confirmButton.textContent = '确定';
        confirmButton.style.backgroundColor ='red';
        confirmButton.style.color = 'white';
        confirmButton.style.padding = '5px 10px';
        confirmButton.style.border = 'none';
        confirmButton.style.cursor = 'pointer';
        confirmButton.onclick = function () {
            // 执行退出登录逻辑，这里通过重定向到login.jsp实现
            window.location.href = "login.jsp";
        };

        var cancelButton = document.createElement('button');
        cancelButton.textContent = '取消';
        cancelButton.style.backgroundColor = 'green';
        cancelButton.style.color = 'white';
        cancelButton.style.padding = '5px 10px';
        cancelButton.style.border = 'none';
        cancelButton.style.cursor = 'pointer';
        cancelButton.onclick = function () {
            // 关闭弹窗，这里通过移除弹窗元素实现
            document.body.removeChild(confirmDiv);
        };

        confirmDiv.appendChild(message);
        confirmDiv.appendChild(confirmButton);
        confirmDiv.appendChild(cancelButton);

        document.body.appendChild(confirmDiv);
    }
</script>
</body>

</html>