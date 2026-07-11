shader_type canvas_item;

uniform sampler2D ConnectionMap: repeat_disable, hint_default_white, filter_nearest;

const int TOP_LEFT = 0;
const int TOP = 1;
const int TOP_RIGHT = 2;
const int LEFT = 3;
const int MIDDLE = 4;
const int RIGHT = 5;
const int BOTTOM_LEFT = 6;
const int BOTTOM = 7;
const int BOTTOM_RIGHT = 8;

uniform float Tolerance: hint_range(0.0, 1.0, 0.00390625) = 0.1f;

bool WithinTolerance(float first, float other) {
	return abs(first - other) <= Tolerance;
}

bool RoughlyEqual(vec4 first, vec4 other) {
	return WithinTolerance(first.x * first.w, other.x * first.w) &&
			WithinTolerance(first.y * first.w, other.y * first.w) &&
			WithinTolerance(first.z * first.w, other.z * first.w) &&
			WithinTolerance(first.w, other.w);
}

void fragment() {
	vec2 ps = TEXTURE_PIXEL_SIZE;
	vec4 con = texture(ConnectionMap, UV);
	vec4[] conList = {
		vec4(0), vec4(0), vec4(0),
		vec4(0), vec4(0), vec4(0),
		vec4(0), vec4(0), vec4(0)
	};
	for (int i = 0; i < 9; i++) {
		int u = i % 3 - 1;
		int v = i / 3 - 1;
		vec2 checkUV = UV + ps * vec2(float(u), float(v));
		conList[i] = texture(ConnectionMap, checkUV);
	}
	vec2 uv = UV;
	uv = round(uv / TEXTURE_PIXEL_SIZE - .5) * TEXTURE_PIXEL_SIZE;
	uv = (UV - uv) / TEXTURE_PIXEL_SIZE;
	uv = 2. * uv - 1.;
	bool isTopLeft = uv.y + uv.x < -1.;
	bool isTopRight = uv.y - uv.x < -1.;
	bool isBottomRight = uv.y + uv.x > 1.;
	bool isBottomLeft = uv.y - uv.x > 1.;
	vec4 result = texture(TEXTURE, UV);
	vec2 newUVOffset = vec2(0);
	if (isBottomLeft) {
		if (RoughlyEqual(conList[BOTTOM], conList[LEFT]) &&
			!RoughlyEqual(conList[MIDDLE], conList[BOTTOM]) &&
			!RoughlyEqual(conList[MIDDLE], conList[LEFT]))
		{
			if (uv.x < -uv.y)
				newUVOffset.x = -1.;
			else
				newUVOffset.y = 1.;
		}
	}
	else
	if (isBottomRight) {
		if (RoughlyEqual(conList[BOTTOM], conList[RIGHT]) &&
			!RoughlyEqual(conList[MIDDLE], conList[BOTTOM]) &&
			!RoughlyEqual(conList[MIDDLE], conList[RIGHT]))
		{
			if (uv.x < uv.y)
				newUVOffset.y = 1.;
			else
				newUVOffset.x = 1.;
		}
	}
	else
	if (isTopLeft) {
		if (RoughlyEqual(conList[TOP], conList[LEFT]) &&
			!RoughlyEqual(conList[MIDDLE], conList[TOP]) &&
			!RoughlyEqual(conList[MIDDLE], conList[LEFT]))
		{
			if (uv.x < uv.y)
				newUVOffset.x = -1.;
			else
				newUVOffset.y = -1.;
		}
	}
	else
	if (isTopRight) {
		if (RoughlyEqual(conList[TOP], conList[RIGHT]) &&
			!RoughlyEqual(conList[MIDDLE], conList[TOP]) &&
			!RoughlyEqual(conList[MIDDLE], conList[RIGHT]))
		{
			if (uv.x < -uv.y)
				newUVOffset.y = -1.;
			else
				newUVOffset.x = 1.;
		}
	}
	COLOR = texture(TEXTURE, UV + ps * newUVOffset);
}
