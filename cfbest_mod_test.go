package main

import "testing"

func TestParseCFBest(t *testing.T) {
	text := "172.64.229.197:443#CleanIP优选 | 全网 | 52ms\n" +
		"104.18.44.118:443#CleanIP优选 | 移动 | 82ms\n" +
		"104.17.58.233:443#CleanIP优选 | 移动 | 86ms\n" +
		"104.17.58.233:443#CleanIP优选 | 联通 | 90ms\n" + // 同 IP 重复，应跳过
		"162.159.160.97:443#CleanIP优选 | 联通 | 45ms\n" +
		"垃圾行没有地址\n"
	got := parseCFBest(text)
	if len(got) != 4 {
		t.Fatalf("期望 4 个，得到 %d 个：%+v", len(got), got)
	}
	want := []string{"优选-全网-01", "优选-移动-01", "优选-移动-02", "优选-联通-01"}
	for i, w := range want {
		if got[i].Name != w {
			t.Fatalf("第 %d 个名字期望 %s，得到 %s", i, w, got[i].Name)
		}
	}
}

