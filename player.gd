extends CharacterBody2D

# 移动速度，可以根据你的游戏节奏调整
@export var speed = 150

# 获取角色动画节点
@onready var animated_sprite = $AnimatedSprite2D

# 存储当前的移动方向
var move_direction = Vector2.ZERO

# 这是一个将按钮名称映射到移动向量的字典
var direction_map = {
	"TouchButton_DownLeft": Vector2(-1, 1).normalized(),  # 左下
	"TouchButton_DownRight": Vector2(1, 1).normalized(),  # 右下
	"TouchButton_UpLeft": Vector2(-1, -1).normalized(),   # 左上
	"TouchButton_UpRight": Vector2(1, -1).normalized()    # 右上
}

# 这是一个标志位，用于在停止移动时，判断最终的待机方向
var last_direction_is_up = false

# --- 新增代码 ---
# 在游戏启动时，设置玩家的初始位置
func _ready():
	# 将玩家的初始位置设置为一个安全的坐标，确保不与边界重叠
	# 你需要根据你的场景背景和边界来调整这个坐标
	position = Vector2(960, 600)
# --- 新增代码结束 ---

# 使用 _physics_process 来处理物理移动
func _physics_process(delta):
	velocity = move_direction * speed
	
	move_and_slide()
	
	update_animation()

# 更新动画的函数
func update_animation():
	var anim_name = ""

	# 如果角色正在移动
	if move_direction != Vector2.ZERO:
		# 判断移动方向是向上还是向下
		if move_direction.y < 0:
			# 向上移动，根据X轴方向决定播放left还是right动画
			if move_direction.x < 0: # 左上
				anim_name = "walk_left"
			else: # 右上
				anim_name = "walk_right"
			last_direction_is_up = true
		else:
			# 向下移动，根据X轴方向决定播放left还是right动画
			if move_direction.x < 0: # 左下
				anim_name = "walk_left"
			else: # 右下
				anim_name = "walk_right"
			last_direction_is_up = false
	else:
		# 如果角色没有移动，根据最后的方向来决定待机动画
		if last_direction_is_up:
			anim_name = "idle_back"
		else:
			anim_name = "idle_front"
	
	animated_sprite.play(anim_name)

# ----------------- 信号连接函数 -----------------
# 当左下按钮被按下时
func _on_touch_button_down_left_pressed():
	move_direction = direction_map["TouchButton_DownLeft"]

# 当左下按钮被松开时
func _on_touch_button_down_left_released():
	move_direction = Vector2.ZERO

# 当右下按钮被按下时
func _on_touch_button_down_right_pressed():
	move_direction = direction_map["TouchButton_DownRight"]

# 当右下按钮被松开时
func _on_touch_button_down_right_released():
	move_direction = Vector2.ZERO

# 当左上按钮被按下时
func _on_touch_button_up_left_pressed():
	move_direction = direction_map["TouchButton_UpLeft"]

# 当左上按钮被松开时
func _on_touch_button_up_left_released():
	move_direction = Vector2.ZERO

# 当右上按钮被按下时
func _on_touch_button_up_right_pressed():
	move_direction = direction_map["TouchButton_UpRight"]

# 当右上按钮被松开时
func _on_touch_button_up_right_released():
	move_direction = Vector2.ZERO
